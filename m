From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build pytorch
Date: Tue, 04 Sep 2018 09:32:59 +0000
Message-ID: <46032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46032
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Upon building pytorch, I am getting the following error:
```
RPATH of binary /nix/store/pg7wfc8gw05w48fi1gw7n7njw6b0crad-python3.6-pytorch-0.4.1/lib/python3.6/site-packages/torch/lib/libcaffe2_gpu.so contains a forbidden reference to /build
```
### Steps to reproduce

run nix-shell on the following input:
```
{ bootstrap ? import <nixpkgs> {} }:

let pkgs_source = fetchTarball "https://github.com/NixOS/nixpkgs/archive/0e7ba35ddc51ee4d40a66efb45e991f9ce2dcab3.tar.gz";
    overlays = [(self: super: {
      haskellPackages = super.haskellPackages.extend (selfHS: superHS: {
      });
    })];
    config = {
      allowUnfree = true;
      cudaSupport = true;
    };
    pkgs = import pkgs_source {inherit overlays; inherit config;};
    py = pkgs.python3.buildEnv.override {
      extraLibs =  with pkgs.python3Packages;
        [
         pytorch
        ];
      ignoreCollisions = true;};
in
  pkgs.stdenv.mkDerivation {
    name = "sh-env";
    buildInputs = [py];
    shellHook = ''
      export LANG=en_US.UTF-8
      export PYTHONIOENCODING=UTF-8
    '';
  }
```
## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.5-200.fc25.x86_64, Fedora, 25 (Server Edition)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(sharid): `"nixpkgs-18.09pre149867.4826f9b828a"`
 - nixpkgs: `/home/xbejea/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46032
