From: "timsears" <timsears@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS-16.03 under virtualbox: xorg: no screens found
Date: Sun, 10 Jul 2016 23:34:09 +0000
Message-ID: <16641.c231617656@nixpkgs.nixlore.dev>
In-Reply-To: <16641@nixpkgs.nixlore.dev>
References: <16641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16641#issuecomment-231617656
X-GitHub-Login: timsears
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on @matthewbauer comment above I note the following found [here](https://www.virtualbox.org/wiki/Downloads)

> Guest Additions update for Linux guests. 
> After the 5.0.16 release, the Guest Additions were updated to support Linux guests with X.Org Server running without root privileges and to fix certain 3D acceleration-related issues. If you experience regressions, please report them in our bugtracker and try to use the 5.0.16 Additions:

It looks like one might need to override `config.boot.kernelPackages` used in `nixpkgs/nixos/modules/virtualisation/virtualbox-guest.nix`. 

Anybody have a suggestion on an easy way to do that?
