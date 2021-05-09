From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: make python an optional dependency
Date: Sun, 09 May 2021 22:13:20 +0000
Message-ID: <86316.rc628950311@nixpkgs.nixlore.dev>
In-Reply-To: <86316.patch.5bf83791297b@nixpkgs.nixlore.dev>
References: <86316@nixpkgs.nixlore.dev> <86316.patch.5bf83791297b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86316#discussion_r628950311
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -237,14 +237,13 @@ let
>               "$out/share/fish/functions/__fish_print_help.fish"
>        sed -e "s|clear;|${getBin ncurses}/bin/clear;|"      \
>            -i "$out/share/fish/functions/fish_default_key_bindings.fish"
> -      sed -e "s|python3|${getBin python3}/bin/python3|"    \

Could you please add to the commit message **why** this change is done?

Just looking at the diff looks like it may break stuff. I unearthed (interestingly, from [your own IRC conversation](https://logs.nix.samueldr.com/nixos/2020-04-28#3380835;)) that simply not supplying any `python` will [skip generating completions](https://github.com/fish-shell/fish-shell/blob/2bc4228d42919fc6600f3e4c21d3a0c7dff05843/share/functions/__fish_config_interactive.fish#L107). May be good to explain that as well, for whoever will stumble over this for whatever reason in the future. I'm sure endlessly thankful if I encounter the rationale for weird-looking changes (especially deletions) in context.
