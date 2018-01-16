From: "ashgillman" <ashgillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.{pygobject3,gst-python} collision on 17.09
Date: Tue, 16 Jan 2018 12:04:22 +0000
Message-ID: <33932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33932
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

collision between `/nix/store/v8j5nk2lhbgs30ld5zgv4p8fsqdicc91-gst-python-1.10.4/lib/python2.7/site-packages/gi/overrides/__init__.py' and `/nix/store/bc3kdjqbw8yvcm80djk1mp20ri26dm6p-python2.7-pygobject-3.24.1/lib/python2.7/site-packages/gi/overrides/__init__.py'

I'm happy to have a crack at fixing. Is there a way to specify a priority for example? If so, which would be preferred.

### Steps to reproduce

nix-build on
```
let pkgs = import <nixpkgs> {};
in
  with pkgs.python27Packages;
  python.buildEnv.override {
    extraLibs = [ gst-python pygobject3 ];
  }
```
Same issue with python35Packages

## Technical details
```
gil at 22:00:55 on nixosx in ~/tmp

♪ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.12.10, NixOS, 17.03.1947.d77e0969a78 (Gorilla)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.14`
 - channels(root): `"nixos-17.09.2752.fea24301317"`
 - channels(gil): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33932
