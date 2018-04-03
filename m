From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rootston module: better defaults
Date: Tue, 03 Apr 2018 13:58:03 +0000
Message-ID: <33085.rc178832988@nixpkgs.nixlore.dev>
In-Reply-To: <33085.rc178466937@nixpkgs.nixlore.dev>
References: <33085@nixpkgs.nixlore.dev> <33085.rc178466937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33085#discussion_r178832988
X-GitHub-Login: primeos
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

Hi :) I think there was a bit of a misunderstanding.

@emersion I think you mean something like this (didn't check the syntax yet, just had a quick look at https://github.com/swaywm/wlroots/pull/341)?:
```ini
[keyboard]
layout = de,us
variant = nodeadkeys
options = grp:alt_shift_toggle,caps:escape
```
I'll have a closer look (maybe open an upstream issue) and make a PR later. Thank you for letting us know how we can improve this module (wasn't aware that this is possible) :smile:.

@gnidorah I assume (might be completely wrong) you where a bit "irritated" by the first comment (at least I initially was). @emersion is the main(?) `wlroots` developer and as I interpret his comment (now), is that he just wanted to help us. (Edit: And you're right these options where not part of the config at the time of this PR, i.e. it's the new "preferred" way.)
