From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix doesn't seem to work with recent Hydra / restricted eval mode
Date: Wed, 28 Feb 2018 05:28:31 +0000
Message-ID: <35207.c369126252@nixpkgs.nixlore.dev>
In-Reply-To: <35207@nixpkgs.nixlore.dev>
References: <35207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35207#issuecomment-369126252
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, can now confirm that `Hydra 2017-11-21 (using nix-2.0)` (and nix-daemon 2.0 for good measure) also does exhibit this issue. I've bumped to the latest nixos-17.09, set `nix.package` to the new `pkgs.nixStable2`, and set `services.hydra.package = pkgs.hydra.override { nixUnstable = pkgs.nixStable2; };`.

However, in my search for a minimal repro, I discovered that IFD works fine. Having Hydra build this works:
```nix
{ nixpkgs }:

let pkgs = import nixpkgs {};
in {
  foo = import (pkgs.runCommand "default.nix" {} ''
    echo 'runCommand: runCommand "foo" {} "touch $out"' > $out
  '') pkgs.runCommand;
}
```
But this does not:
```nix
{ nixpkgs }:

let pkgs = import nixpkgs {};
in {
  foo = pkgs.haskellPackages.callCabal2nix "mtl" (pkgs.fetchFromGitHub {
    owner = "haskell";
    repo = "mtl";
    rev = "c7d396732bd45e409478bd4df1d0ca95d6f39356";
    sha256 = "1ama43hhhlnsil9c6vf6lm554cm0q2z1jr93r502mclzh9swhih0";
  }) {};
}
```
So IFD works fine I think. It's something else about `callCabal2nix`.

---

To reproduce the Hydra server in a VM, clone [simple-hydra](https://github.com/ElvishJerricco/simple-hydra) and use `nixos-rebuild build-vm`, with the latest nixos-17.09 for `nixpkgs`:
```nix
# Use this with `nixos-rebuild build-vm` to build a VM for testing Hydra.
#
#   $ nixos-rebuild -I nixos-config=`pwd`/example.nix build-vm
#   $ ./result/bin/run-nixos-vm

{ pkgs, config, ... }:

{
  imports = [./simple-hydra <nixpkgs/nixos/modules/virtualisation/qemu-vm.nix>];

  users.users.root.initialPassword = "test";

  virtualisation = {
    graphics = false;
    memorySize = 8000; # M
    diskSize = 50000; # M
    writableStoreUseTmpfs = false;
  };

  simple-hydra.enable = true;
  simple-hydra.hostName = "hydra.example.org";
  simple-hydra.useNginx = false;

  services.hydra.package = pkgs.hydra.override { nixUnstable = pkgs.nixStable2; };

  networking.firewall.allowedTCPPorts = [ 3000 ];
}
```
