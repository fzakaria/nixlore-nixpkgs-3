From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion when using allowUnfree
Date: Fri, 24 Mar 2017 11:15:37 +0000
Message-ID: <24251.c288996166@nixpkgs.nixlore.dev>
In-Reply-To: <24251@nixpkgs.nixlore.dev>
References: <24251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24251#issuecomment-288996166
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly no.
I get exactly the same error.

Even when disabling the xserver and everything else.
```nix
{ config, lib, pkgs, ... }:
{
  services.xserver.videoDrivers = lib.mkMerge [["nouveau"] (lib.mkIf config.nixpkgs.config.allowUnfree ["nvidia"])];
}
```
```shell
> nixos-rebuild build -I nixos-config=test.nix
building Nix...
error: infinite recursion encountered, at undefined position
(use ‘--show-trace’ to show detailed location information)
building the system configuration...
error: infinite recursion encountered, at undefined position
(use ‘--show-trace’ to show detailed location information)
```
