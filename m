From: "Radivarig" <Radivarig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: *** abort because of serious configure-time warning from Cabal
Date: Tue, 12 Dec 2017 09:23:19 +0000
Message-ID: <32586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32586
X-GitHub-Login: Radivarig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Simmilar to #2527, #3822 but no activity since 2014.
When trying to install multiple specific haskell packages that require different versions of the same package I get this:
```
...
Warning: This package indirectly depends on multiple versions of the same
package. This is highly likely to cause a compile failure.
package universum-0.8.0 requires containers-0.5.10.2
package binary-0.8.3.0 requires containers-0.5.7.1
...
*** abort because of serious configure-time warning from Cabal
```
### Steps to reproduce
`nix-build` this expression:
```nix
{nixpkgs ? <nixpkgs>}:
let pkgs = import <nixpkgs> {};
in
with pkgs.haskell.lib;
with pkgs.haskellPackages;
let

# uncompress and cd into first directory
fetchurlUntar = name: payload: pkgs.runCommand name {src = pkgs.fetchurl payload;} ''
  tar xzf "$src"
  export FIRST_DIR=$(ls -d */ | head -n 1)
  cp -r "$FIRST_DIR" $out
'';

# use fetchgit then callCabal2nix
gitCabalPkg = name: payload: context:
  dontHaddock (dontCheck (callCabal2nix name (pkgs.fetchgit payload) context));

# use fetchurl and uncompress then callCabal2nix
tarCabalPkg = name: payload: context:
  dontHaddock (dontCheck (callCabal2nix name (fetchurlUntar name payload) context));

# use callHackage
hackagePkg = name: version: context:
  dontHaddock (dontCheck (callHackage name version context));

# recursive reference overrides
packages = rec {
  fmt = hackagePkg "fmt" "0.5.0.0" {};
  containers = hackagePkg "containers" "0.5.10.2" {};

  universum = gitCabalPkg "universum" {
    url = "https://github.com/serokell/universum.git";
    rev = "1390ed2f708c73b96dc88108579d769c809332d1"; # 0.8.0
  } {
    inherit containers;
  };

  log-warper = tarCabalPkg "log-warper" {
    url = "https://github.com/serokell/log-warper/archive/v1.7.2.tar.gz";
    sha256 = "3ef1b77f1d5087d95fc300d8625e157f007a2bbe4388a5154f2afb05ca17681a";
  } {
    inherit containers;
    inherit fmt;
    inherit universum;
  };

};

in
packages

```
What is the problem behind having two versions of the same package for different packages?

## Technical details
```bash
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.66, NixOS, 17.09.2281.b4a0c011e81 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32586
