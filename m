From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make hardware.enableAllFirmware enable *all* firmware
Date: Tue, 02 Apr 2019 11:29:44 +0000
Message-ID: <58509.c478955391@nixpkgs.nixlore.dev>
In-Reply-To: <58509@nixpkgs.nixlore.dev>
References: <58509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58509#issuecomment-478955391
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering the closure size of the result of nixos-rebuild build-vm on the following configuration:
```nix
{ config, pkgs, ... }:
{
  boot.loader.grub.enable = true;
  boot.loader.grub.version = 2;
  hardware.enableAllFirmware = true;
  users.users.root.initialPassword = "foo";
  system.stateVersion = "19.03"; # Did you read the comment?
  nixpkgs.config.allowUnfree = true;
}
```
before: 1714696288
after: 1742443672
a difference of 26M.
