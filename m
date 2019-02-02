From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scid-vs-pc: 4.18.1 -> 4.19
Date: Sat, 02 Feb 2019 02:16:06 +0000
Message-ID: <53800.rc253249259@nixpkgs.nixlore.dev>
In-Reply-To: <53800.patch.b7f7b5e8beea@nixpkgs.nixlore.dev>
References: <53800@nixpkgs.nixlore.dev> <53800.patch.b7f7b5e8beea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53800#discussion_r253249259
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/scid-vs-pc/default.nix b/pkgs/games/scid-vs-pc/default.nix
> @@ -42,23 +42,37 @@ stdenv.mkDerivation rec {
>    dontPatchShebangs = true;
>  
>    postFixup = ''
> -    for cmd in sc_addmove sc_eco sc_epgn scidpgn \
> -               sc_import sc_spell sc_tree spliteco
> -    do
> +    for cmd in sc_remote scidpgn ; do

When you iterate over "sc_remote" you execute
```bash
sed -i -e '1c#!'"$out"'/bin/tcscid' "$out/bin/sc_remote"
```
but then below we overwrite the same shebang when we do
```
sed -i -e '1c#!${tk}/bin/wish' "$out/bin/sc_remote"
```
