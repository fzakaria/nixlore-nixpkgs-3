From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: Remove static libs using host platform extension
Date: Wed, 28 Nov 2018 04:39:39 +0000
Message-ID: <51155.rc236938411@nixpkgs.nixlore.dev>
In-Reply-To: <51155.rc236918074@nixpkgs.nixlore.dev>
References: <51155@nixpkgs.nixlore.dev> <51155.rc236918074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51155#discussion_r236938411
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -70,7 +70,8 @@ let
>            # Remove static libraries in case dynamic are available.
>            for i in $out/lib/*.a; do
>              name="$(basename "$i")"
> -            if [ -e "$lib/lib/''${name%.a}.so" ] || [ -e "''${i%.a}.so" ]; then
> +            ext="${stdenv.hostPlatform.extensions.sharedLibrary}"
> +            if [ -e "$lib/lib/''${name%.a}$ext" ] || [ -e "''${i%.a}$ext" ]; then

I'm quite convinced that the conditional code needs to stay:
```
$ nix-build -A postgresql -A postgresql.lib`
# -snip-
$ ls result/lib/*.a
result/lib/libpgcommon.a  result/lib/libpgfeutils.a  result/lib/libpgport.a
```
Which would be removed if I dropped the conditionals and used `rm -f`.
