From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dockerTools.pullImage` fails to pull image when behind corporate proxy
Date: Wed, 13 Sep 2017 07:21:33 +0000
Message-ID: <29271.c329081545@nixpkgs.nixlore.dev>
In-Reply-To: <29271@nixpkgs.nixlore.dev>
References: <29271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29271#issuecomment-329081545
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo your expression worked on 17.09 with minor change - sha256 needed to be different. Otherwise, here is how it looked:
```
soul :: ~ // ‹local› » nix-build -E 'with import <nixpkgs> {}; pkgs.runCommand "pull" {impureEnvVars=pkgs.stdenv.lib.fetchers.proxyImpureEnvVars; outputHashMode="flat"; outputHashAlgo="sha256"; outputHash="1ncmnh8w0a35dd8mjlf0piy2sjj8i4gckkwaj4h4g8c5p1mkb2c7";} "${pkgs.skopeo}/bin/skopeo copy docker://library/ubuntu docker-archive://$out:ubuntu:latest"'
these derivations will be built:
  /nix/store/6hqc7w9zamcxmmri1vmvqv1ld67f18px-pull.drv
building path(s) ‘/nix/store/nm2872jzyvccy0j6j54vvzx3bgd439v8-pull’
Getting image source signatures
Copying blob sha256:d5c6f90da05dc7e77d2e5fef63c341ab05ba2a03396ab5ae8f18814a7bbf5265
 44.75 MB / 45.07 MB
Copying blob sha256:bbbe761fcb565a007b458e09e08ecb88947f647f57be819a492a6b23694cefd8
 0 B / 849 B 5.07 MB
Copying blob sha256:7afa5ede606fb1845e42f0d4816d2a7593a2b666ff9ca4722dcd2cff8a541acf
 0 B / 617 B B
Copying blob sha256:f6b7253b56f434d6e4d97d259cb1007481cf670df2e04229e83cf37db33d96eb
 0 B / 854 B B
Copying blob sha256:2b8db33536d447786cf57cca870fdd7d50d55fd67060c06252edc1c8db456a8f
 0 B / 170 B B
Copying config sha256:8b72bba4485f1004e8378bc6bc42775f8d4fb851c750c6c0329d3770b3a09086
 0 B / 3.53 KB
Writing manifest to image destination
Storing signatures
/nix/store/nm2872jzyvccy0j6j54vvzx3bgd439v8-pull
```
