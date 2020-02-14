From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 3.0.2 -> 3.1.0
Date: Fri, 14 Feb 2020 19:30:09 +0000
Message-ID: <79941.rc379606369@nixpkgs.nixlore.dev>
In-Reply-To: <79941.rc379290965@nixpkgs.nixlore.dev>
References: <79941@nixpkgs.nixlore.dev> <79941.rc379290965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79941#discussion_r379606369
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -142,8 +138,6 @@ let
>              "$out/share/fish/functions/prompt_pwd.fish"
>        sed -i "s|nroff |${groff}/bin/nroff |"               \
>              "$out/share/fish/functions/__fish_print_help.fish"
> -      sed -i "s|/sbin /usr/sbin||" \
> -            "$out/share/fish/functions/__fish_complete_subcommand_root.fish"

This particular sed in question is mucking with the completions for `sudo` and `doas`. I wish I knew why Fish thought it had to muck with the `PATH` in general for completions of those two commands.
