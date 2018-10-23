From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.sway-beta: module init (temporary until sway-beta becomes sway-1.0)
Date: Tue, 23 Oct 2018 20:45:08 +0000
Message-ID: <48916.rc227557343@nixpkgs.nixlore.dev>
In-Reply-To: <48916@nixpkgs.nixlore.dev>
References: <48916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48916#discussion_r227557343
X-GitHub-Login: colemickens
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

It might be nice to keep this since some users will need to set various XKB_ env vars before starting sway, but OTOH, if we remove it we can remove the sway wrapper entirely...

thoughts?
