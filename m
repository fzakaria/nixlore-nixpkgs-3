From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: make python an optional dependency
Date: Sun, 09 May 2021 22:19:24 +0000
Message-ID: <86316.rc628950879@nixpkgs.nixlore.dev>
In-Reply-To: <86316.rc628950311@nixpkgs.nixlore.dev>
References: <86316@nixpkgs.nixlore.dev> <86316.rc628950311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86316#discussion_r628950879
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -237,14 +237,13 @@ let
>               "$out/share/fish/functions/__fish_print_help.fish"
>        sed -e "s|clear;|${getBin ncurses}/bin/clear;|"      \
>            -i "$out/share/fish/functions/fish_default_key_bindings.fish"
> -      sed -e "s|python3|${getBin python3}/bin/python3|"    \

You're absolutely right; if I feel the need to explain it in the PR body it should also be in the commit message.

Note that what you're referring to there is not current anymore since I patched fish before opening this PR.
