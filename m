From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway: Switch to 1.0
Date: Mon, 11 Mar 2019 17:17:36 +0000
Message-ID: <57414.rc264339532@nixpkgs.nixlore.dev>
In-Reply-To: <57414.patch.578fe3f5a02f@nixpkgs.nixlore.dev>
References: <57414@nixpkgs.nixlore.dev> <57414.patch.578fe3f5a02f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57414#discussion_r264339532
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
> @@ -28,22 +28,29 @@ let
>  in {
>    options.programs.sway = {
>      enable = mkEnableOption ''
> -      the tiling Wayland compositor Sway. After adding yourself to the "sway"
> -      group you can manually launch Sway by executing "sway" from a terminal.
> -      If you call "sway" with any parameters the extraSessionCommands won't be
> -      executed and Sway won't be launched with dbus-launch'';
> +      Sway, the i3-compatible tiling Wayland compositor

We should probably keep the following:

> You can manually launch Sway by executing "sway" from a terminal.

(TODO: systemd user units and support for login managers)

The behaviour of `extraSessionCommands` is more intuitive now and it is probably better not to document it (or just say that these commands should not take too long and should be safe to run multiple times (e.g. `extraSessionCommands` will also be executed when running `sway --version` on a virtual terminal).
