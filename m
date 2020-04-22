From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onedrive: init
Date: Wed, 22 Apr 2020 23:16:34 +0000
Message-ID: <77734.rc413396269@nixpkgs.nixlore.dev>
In-Reply-To: <77734.patch.8132886abdde@nixpkgs.nixlore.dev>
References: <77734@nixpkgs.nixlore.dev> <77734.patch.8132886abdde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77734#discussion_r413396269
X-GitHub-Login: peterhoeg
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

I personally don't like the use of a launcher like this as you cannot individually start and stop the onedrive instances as the launcher will process all you have configured. IMHO, it's far better to just create the `onedrive@` unit and have the user activate what needs to be activated. If multiple instances are expected, you could wrap those in a `onedrive.target` and have `default.target` pull in `onedrive.target`. That gives you a way to start them all at one go as well as start/stop them individually.
