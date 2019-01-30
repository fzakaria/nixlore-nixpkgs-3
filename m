From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.buildLayeredImage: files modified time are lost
Date: Wed, 30 Jan 2019 17:58:48 +0000
Message-ID: <54955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54955
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Maybe it's a limitation of the nix store but I'm using `dockerTools.buildLayeredImage` to ship web apps and the static files are served with `last-modified: Thu, 01 Jan 1970 00:00:01 GMT` which caused problems with a web server that would return 304 if the last-modified date matched but not the etag.

### Steps to reproduce

default.nix
```nix
with (import <nixpkgs> {});
stdenv.mkDerivation {
  name = "test-docker-mtime";

  src = /home/me/dev/nix-docker/staging;

  installPhase = ''
    mkdir -p $out
    cp $src/test $out/test
  '';
}
```
docker.nix
```nix
with import <nixpkgs> {};

let
  test-docker-mtime = import ./default.nix;
in pkgs.dockerTools.buildLayeredImage {
  created = "now";
  name = "test-docker-mtime";
  tag = "latest";

  contents = [
     test-docker-mtime
     pkgs.bash
     pkgs.coreutils
  ];
}
```
mkdir staging
touch staging/test

nix-build docker.nix && docker load < ./result
docker run -it --rm test-docker-mtime bash

**inside the container:**
bash-4.4# ls -l test
lrwxrwxrwx 1 0 0 66 Jan  1  1970 test -> /nix/store/99jka132ijzvvgxag0mlimvdim4k0d4f-test-docker-mtime/test
bash-4.4# ls -l /nix/store/99jka132ijzvvgxag0mlimvdim4k0d4f-test-docker-mtime/test
-r--r--r-- 1 0 0 0 Jan  1  1970 /nix/store/99jka132ijzvvgxag0mlimvdim4k0d4f-test-docker-mtime/test

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.16, NixOS, 19.03.git.bc41317 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-18.09.1985.749a3a0d00b, nixos-unstable-19.03pre166987.bc41317e243"`
 - channels(bbigras2): `"home-manager-18.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54955
