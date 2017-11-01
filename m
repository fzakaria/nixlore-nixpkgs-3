From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chrootenv: buildFHSUserEnv doesn't work inside sandbox
Date: Wed, 01 Nov 2017 18:44:12 +0000
Message-ID: <31104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31104
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`buildFHSUserEnv` doesn't work inside sandbox. It can sometimes be useful to build, or unpack something in an environment that has a lot of assumptions (say, self-extracting checksummed executable, or build system that expects FHS-compliant paths).

### Steps to reproduce

Given `/etc/nixos/configuration.nix` containing:
```
nix.useSandbox = true;
```
Given `example.nix`:
```
{ stdenv, buildFHSUserEnv }:

let
  buildEnv = buildFHSUserEnv {
    name = "example-build-env";
    runScript = "echo hello";
    targetPkgs = pkgs: [];
  };
in

stdenv.mkDerivation {
  name = "example";
  unpackPhase = ":";
  buildPhase = "${buildEnv}/bin/${buildEnv.name}";
  installPhase = "ln -s ${buildEnv} $out";
}
```
```
$ nix-build -E "with import <nixpkgs> {}; callPackage ./example.nix {}"
these derivations will be built:
  /nix/store/dm11jjsk39lh8lhi8l88pzvvw85d5c3h-example.drv
building path(s) ‘/nix/store/mq3nlfsalghxj87v41yc4wvkm8196mzs-example’
unpacking sources
patching sources
configuring
no configure script, doing nothing
building
/nix/store/iwxs4nwk80arwkvqdjqcy74r34wcg3wl-chroot-user:45:in `block in make_fcall': No such file or directory (Errno::ENOENT)
	from /nix/store/iwxs4nwk80arwkvqdjqcy74r34wcg3wl-chroot-user:131:in `block in <main>'
	from /nix/store/iwxs4nwk80arwkvqdjqcy74r34wcg3wl-chroot-user:128:in `each'
	from /nix/store/iwxs4nwk80arwkvqdjqcy74r34wcg3wl-chroot-user:128:in `<main>'
builder for ‘/nix/store/dm11jjsk39lh8lhi8l88pzvvw85d5c3h-example.drv’ failed with exit code 1
```
## Technical details

* System: 18.03pre118631.66b63d2f5a (Impala)
* Nix version: 1.11.15
* Nixpkgs version: e2edccae47dc4972ec16bdeb6eb5374f7631fea8
* Sandboxing enabled: yes

/cc @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31104
