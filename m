From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rootston module: better defaults
Date: Tue, 03 Apr 2018 16:48:41 +0000
Message-ID: <33085.rc178890420@nixpkgs.nixlore.dev>
In-Reply-To: <33085.rc178466937@nixpkgs.nixlore.dev>
References: <33085@nixpkgs.nixlore.dev> <33085.rc178466937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33085#discussion_r178890420
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/rootston.nix b/nixos/modules/programs/rootston.nix
> @@ -21,14 +22,28 @@ in {
> [...]
> +    extraSessionCommands = mkOption {
> +      type = types.lines;
> +      default = "";
> +      example = ''
> +        # Define a keymap (US QWERTY is the default)
> +        export XKB_DEFAULT_LAYOUT=de,us
> +        export XKB_DEFAULT_VARIANT=nodeadkeys
> +        export XKB_DEFAULT_OPTIONS=grp:alt_shift_toggle,caps:escape

@emersion @primeos Ah, got it, thank you guys!
