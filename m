From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.pullImage should have `amd64` as default arch
Date: Wed, 19 Sep 2018 06:12:08 +0000
Message-ID: <46879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46879
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The default value for the `arch` argument of `dockerTools.pullImage` is `x86_64`, but docker calls this `amd64`. This results in errors like:
```
time="2018-09-19T06:08:49Z" level=fatal msg="Error choosing an image from manifest list docker://alpine@sha256:621c2f39f8133acb8e64023a94dbdf0d5ca81896102b9e57c0dc184cadaf5528: no image found in manifest list for architecture x86_64, OS linux"
```

**WORKAROUND:** Pass `arch = "amd64"` explicitly in your `dockerTools.pullImage` calls.

### Steps to reproduce

This nix expression will trigger the bug:

```nix
let
  nixpkgs = import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/18.09-beta.tar.gz";
    sha256 = "147xyn8brvkfgz1z3jbk13w00h6camnf6z0bz0r21g9pn1vv7sb0";
  }) {};

  image = nixpkgs.dockerTools.pullImage {
    imageName = "alpine";
    imageDigest = "sha256:621c2f39f8133acb8e64023a94dbdf0d5ca81896102b9e57c0dc184cadaf5528";
    sha256 = "014b56yixyz6mqli08sh8g0hi00qd0rh9fxcmqz4cdsdcvb4b4sj";
  };
in
  image
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.67, NixOS, 18.03.133235.305f13d3d73 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.133235.305f13d3d73, nixos-unstable-18.03pre124947.33a4de2941d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46879
