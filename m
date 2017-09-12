From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dockerTools.pullImage` fails to pull image when behind corporate proxy
Date: Tue, 12 Sep 2017 17:15:42 +0000
Message-ID: <29271.c328921536@nixpkgs.nixlore.dev>
In-Reply-To: <29271@nixpkgs.nixlore.dev>
References: <29271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29271#issuecomment-328921536
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo It does not pull image with your expression. Here is what I get:
```
$ nix-build -E 'with import <nixpkgs> {}; pkgs.runCommand "pull" {} "${pkgs.skopeo}/bin/skopeo copy docker://library/ubuntu docker-archive://$out:ubuntu:latest"'
these derivations will be built:
  /nix/store/cg2vjrpylkr21w6d8ifa3cljfg2wwc5q-pull.drv
building path(s) ‘/nix/store/r1i45jskz9izfsfj1r0ppk7lg6cqkxw8-pull’
time="2017-09-12T17:10:36Z" level=fatal msg="Error initializing image from source docker://ubuntu:latest: pinging docker registry returned: Get https://registry-1.docker.io/v2/: dial tcp: lookup registry-1.docker.io: no such host"
builder for ‘/nix/store/cg2vjrpylkr21w6d8ifa3cljfg2wwc5q-pull.drv’ failed with exit code 1
error: build of ‘/nix/store/cg2vjrpylkr21w6d8ifa3cljfg2wwc5q-pull.drv’ failed
```
On the other side pulling an image explicitly works as expected:
```
$ docker pull ubuntu
Using default tag: latest
latest: Pulling from library/ubuntu
d5c6f90da05d: Pull complete
1300883d87d5: Pull complete
c220aa3cfc1b: Pull complete
2e9398f099dc: Pull complete
dc27a084064f: Pull complete
Digest: sha256:34471448724419596ca4e890496d375801de21b0e67b81a77fd6155ce001edad
Status: Downloaded newer image for ubuntu:latest
```
And in case it might help here is the output for `sudo systemctl status docker`:
```
● docker.service - Docker Application Container Engine
   Loaded: loaded (/nix/store/wna98yzg6h5rdw2mkwmzf2vafb0hrfxs-docker-17.06.2-ce/etc/systemd/system/docker.service; enabled; vendor preset: enabled)
  Drop-In: /nix/store/wbilykgmh3idnbak620gw2kkdirlwfpn-system-units/docker.service.d
           └─overrides.conf
   Active: active (running) since Tue 2017-09-12 19:05:16 CEST; 8min ago
     Docs: https://docs.docker.com
 Main PID: 826 (dockerd)
    Tasks: 24 (limit: 4915)
   Memory: 220.5M
      CPU: 6.005s
   CGroup: /system.slice/docker.service
           ├─826 /nix/store/wna98yzg6h5rdw2mkwmzf2vafb0hrfxs-docker-17.06.2-ce/libexec/docker/dockerd --group=docker --host=fd:// --log-driver=json-file -H unix:///var/run/docker.sock -H tcp://0.0.0.0:2375 --insecure-registry test-docker-hub:5000 --insecure-registry test-docker-hub:5043 --log-opt max-size=1M --log-opt max-file=1
           └─950 docker-containerd -l unix:///var/run/docker/libcontainerd/docker-containerd.sock --metrics-interval=0 --start-timeout 2m --state-dir /var/run/docker/libcontainerd/containerd --shim docker-containerd-shim --runtime docker-runc

Sep 12 19:05:16 soul dockerd[826]: time="2017-09-12T19:05:16.612257939+02:00" level=info msg="Loading containers: done."
Sep 12 19:05:16 soul dockerd[826]: time="2017-09-12T19:05:16.700291948+02:00" level=warning msg="failed to retrieve docker-runc version: unknown output format: runc version 1.0.0-rc3\nspec: 1.0.0-rc5\n"
Sep 12 19:05:16 soul dockerd[826]: time="2017-09-12T19:05:16.734332234+02:00" level=info msg="Daemon has completed initialization"
Sep 12 19:05:16 soul dockerd[826]: time="2017-09-12T19:05:16.734360420+02:00" level=info msg="Docker daemon" commit=cec0b72a9940e047e945a09e1febd781e88366d6 graphdriver=overlay2 version=17.06.2-ce
Sep 12 19:05:16 soul systemd[1]: Started Docker Application Container Engine.
Sep 12 19:05:16 soul dockerd[826]: time="2017-09-12T19:05:16.741744839+02:00" level=info msg="API listen on [::]:2375"
Sep 12 19:05:16 soul dockerd[826]: time="2017-09-12T19:05:16.741788753+02:00" level=info msg="API listen on /var/run/docker.sock"
Sep 12 19:05:16 soul dockerd[826]: time="2017-09-12T19:05:16.741800813+02:00" level=info msg="API listen on /var/run/docker.sock"
Sep 12 19:09:40 soul dockerd[826]: time="2017-09-12T19:09:40.638731809+02:00" level=warning msg="failed to retrieve docker-runc version: unknown output format: runc version 1.0.0-rc3\nspec: 1.0.0-rc5\n"
Sep 12 19:11:35 soul dockerd[826]: time="2017-09-12T19:11:35.847510344+02:00" level=warning msg="failed to retrieve docker-runc version: unknown output format: runc version 1.0.0-rc3\nspec: 1.0.0-rc5\n"
```
