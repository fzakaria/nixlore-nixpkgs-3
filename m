From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onedrive: init
Date: Thu, 04 Jun 2020 09:48:09 +0000
Message-ID: <77734.rc435129500@nixpkgs.nixlore.dev>
In-Reply-To: <77734.rc413396269@nixpkgs.nixlore.dev>
References: <77734@nixpkgs.nixlore.dev> <77734.rc413396269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77734#discussion_r435129500
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/onedrive.nix b/nixos/modules/services/networking/onedrive.nix
> @@ -0,0 +1,88 @@
> +{ config, lib, pkgs, ... }:
> +let
> +  cfg = config.services.onedrive;
> +
> +  onedriveLauncher =  pkgs.writeShellScriptBin

This launcher only helps in one way- starting all (say 4) onedrive service instances. This launcher is auto-started because it is `wantedBy` `default.target`. One can manually start the launcher. 

One can also manually start and stop individual onedrive client instance services.
