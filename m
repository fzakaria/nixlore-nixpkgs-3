From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.sway-beta: module init (temporary until sway-beta becomes sway-1.0)
Date: Tue, 23 Oct 2018 22:10:11 +0000
Message-ID: <48916.rc227583683@nixpkgs.nixlore.dev>
In-Reply-To: <48916.rc227557343@nixpkgs.nixlore.dev>
References: <48916@nixpkgs.nixlore.dev> <48916.rc227557343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48916#discussion_r227583683
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
> @@ -4,82 +4,30 @@ with lib;
> [...]
> -      If you call "sway" with any parameters the extraSessionCommands won't be
> -      executed and Sway won't be launched with dbus-launch'';
> -
> -    extraSessionCommands = mkOption {
> -      type = types.lines;
> -      default = "";
> -      example = ''
> -        # Define a keymap (US QWERTY is the default)

We can remove this for `Sway 1.0` because it can/should be configured in the sway configuration, see https://github.com/swaywm/sway/wiki#keyboard-layout, but we should make that obvious (e.g. print an error message with instructions, if this option is set after the switch to 1.0).
