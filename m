From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config generates duplicate fileSystems entries and swapDevices
Date: Tue, 06 Aug 2019 09:32:00 +0000
Message-ID: <65773.c518591139@nixpkgs.nixlore.dev>
In-Reply-To: <65773@nixpkgs.nixlore.dev>
References: <65773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65773#issuecomment-518591139
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, options in `hardware-configuration.nix` should be set with `lib.mkDefault`: https://github.com/NixOS/nixpkgs/issues/33018#issuecomment-435437270

Until this is fixed, you can use
```
{ lib, config, pkgs, ... }: {
...
  fileSystems = {
    "/".device = lib.mkForce "/dev/mapper/vg-root";
    "/home".device = lib.mkForce "/dev/mapper/vg-home";
  };
  # this may break zramSwap module if you use it, so uncomment with care
  # swapDevices = lib.mkForce [ { device = "/dev/mapper/vg-swap"; } ];
...
}
```
