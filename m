From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 3.0.2 -> 3.1.0
Date: Fri, 14 Feb 2020 19:59:59 +0000
Message-ID: <79941.rc379618906@nixpkgs.nixlore.dev>
In-Reply-To: <79941.rc379290965@nixpkgs.nixlore.dev>
References: <79941@nixpkgs.nixlore.dev> <79941.rc379290965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79941#discussion_r379618906
X-GitHub-Login: cole-h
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

That is strange. Especially since overwriting with the older `sudo` completion without the `PATH` fiddling, everything works as expected on my system (same amount of suggested binaries). I'll follow your suggestion and `sed` those as well, and open a follow-up PR addressing the necessity of `postInstall`, so we can get this merged sooner rather than later.

Something to be done at a later date is ask upstream whether or not this `PATH` fiddling is really necessary.
