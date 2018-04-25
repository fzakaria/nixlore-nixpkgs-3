From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ecryptfs nixos test fails due to ecryptfs-migrate-home failure
Date: Wed, 25 Apr 2018 23:43:55 +0000
Message-ID: <39510.c384467658@nixpkgs.nixlore.dev>
In-Reply-To: <39510@nixpkgs.nixlore.dev>
References: <39510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39510#issuecomment-384467658
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to manually run `ecryptfs-migrate-home` in a VM works fine:

vm.nix:
```nix
{ config, pkgs, ... }:

{
  virtualisation.graphics = false;

  security.pam.enableEcryptfs = true;
  boot.kernelModules = [ "ecryptfs" ];

  environment.systemPackages = with pkgs; [ vim lsof ];

  users.extraUsers = {
    root.initialHashedPassword = "";

    guest = {
      isNormalUser = true;
      uid = 1000;
      initialPassword = "foobar";
      extraGroups = [ "users" "wheel" ];
    };
  };
}
```
Then:
```
nix-build -E 'with import <nixpkgs/nixos> { configuration = import ./vm.nix; }; vm' && rm -vf nixos.qcow2 && ./result/bin/run-nixos-vm 
```
And `ecryptfs-migrate-home -u guest` (logged in as root) then logout and login as guest. Everything works.
