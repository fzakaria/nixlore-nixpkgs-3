From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change virtualization-options for nixos-rebuild build-vm
Date: Sun, 07 Feb 2021 17:11:57 +0000
Message-ID: <59219.c774711048@nixpkgs.nixlore.dev>
In-Reply-To: <59219@nixpkgs.nixlore.dev>
References: <59219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59219#issuecomment-774711048
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe not ideal, but it seems to be working to do the following in configuration.nix:
```
{ config, pkgs, ...}:
{
  imports = [ <nixpkgs/nixos/modules/virtualisation/qemu-vm.nix> ];
  virtualisation.memorySize = "1G";
}
```
