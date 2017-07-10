From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker tools layering with pullImage is broken
Date: Mon, 10 Jul 2017 22:25:37 +0000
Message-ID: <27294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27294
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to commit 8d3cb0af9e24b867df45fc7f35eddbf3e4449404, you could layer images using `pullImage` by doing this
```
with import ((import <nixpkgs> { }).fetchFromGitHub {
 owner = "NixOS";
 repo = "nixpkgs";
 rev = "4cccbc256c3225c1cbfc58faff7149cc59b98be4";
 sha256 = "0gk8zw5rd5198w8rrskzw7vj9yz3555gs9d6wpfklh2lz0sh5m6z";
 }) { };

with pkgs.dockerTools;

rec {
  redis = buildImage {
    name = "redis";
    tag = "latest";

    # for example's sake, we can layer redis on top of bash or debian
    fromImage = pullImage {
      imageName = "alpine";
      imageTag = "3.3";
      # imageId = "f58d61a874bedb7cdcb5a409ebb0c53b0656b880695c14e78a69902873358d5f";
      sha256 = "10wbq7633vg8j5jp692a7kpqg0pki06g656i26n5cyk1ygv9wqfm";
    };

    contents = pkgs.redis;
    runAsRoot = ''
      mkdir -p /data
    '';

    config = {
      Cmd = [ "/bin/redis-server" ];
      WorkingDir = "/data";
      Volumes = {
        "/data" = {};
      };
    };
  };
}
```
Build with `nix-build -A redis redis.nix`.

After that commit, layering with `pullImage` no longer works. Instead, when you do `docker load < result`, the image that gets loaded is the alpine image.

Looking at the created file, you can see that both layers are present
```
$ tar tf result
./
./54c0c062f9ef94fc586886c822ddb34c79aca49b04ce57b40347391945f3a2bb/
./54c0c062f9ef94fc586886c822ddb34c79aca49b04ce57b40347391945f3a2bb/layer.tar
./54c0c062f9ef94fc586886c822ddb34c79aca49b04ce57b40347391945f3a2bb/json
./54c0c062f9ef94fc586886c822ddb34c79aca49b04ce57b40347391945f3a2bb/VERSION
./606fed0878ec0dd7496630a8e2685b4aa8421bfdb210a000a6ca177831357fef.json
./16428f4439fde02399c3c772d694299fdf02cf01ddb2bd70569f1c611cb1b06d/
./16428f4439fde02399c3c772d694299fdf02cf01ddb2bd70569f1c611cb1b06d/layer.tar
./16428f4439fde02399c3c772d694299fdf02cf01ddb2bd70569f1c611cb1b06d/json
./16428f4439fde02399c3c772d694299fdf02cf01ddb2bd70569f1c611cb1b06d/VERSION
./manifest.json
./repositories
```
Expanding further, you can which layer has redis
```
$ tar tf tmp/16428f4439fde02399c3c772d694299fdf02cf01ddb2bd70569f1c611cb1b06d/layer.tar 
./
./bin/
./bin/redis-sentinel
./bin/redis-benchmark
./bin/redis-check-aof
./bin/redis-check-rdb
./bin/redis-cli
./bin/redis-server
./data/
./.wh.proc
./.wh.sys
nix/
nix/store/
nix/store/vzhrb2vwp5z5ijzaigrah9pifp3nn41p-glibc-2.25/
nix/store/vzhrb2vwp5z5ijzaigrah9pifp3nn41p-glibc-2.25/etc/
<snip>
```
and which layer has alpine
```
$ tar tf tmp/54c0c062f9ef94fc586886c822ddb34c79aca49b04ce57b40347391945f3a2bb/layer.tar 
bin/
bin/ash
bin/base64
bin/bbconfig
bin/busybox
bin/cat
bin/catv
bin/chgrp
bin/chmod
bin/chown
bin/conspy
<snip>
```
The problem is that the `manifest.json` only includes the alpine layer and the alpine repo tags
```
$ cat manifest.json 
[{"Config":"606fed0878ec0dd7496630a8e2685b4aa8421bfdb210a000a6ca177831357fef.json","RepoTags":["alpine:3.3"],"Layers":["54c0c062f9ef94fc586886c822ddb34c79aca49b04ce57b40347391945f3a2bb/layer.tar"]}]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27294
