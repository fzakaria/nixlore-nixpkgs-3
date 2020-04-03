From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Ignore error of symlink
Date: Fri, 03 Apr 2020 08:12:54 +0000
Message-ID: <83605.rc402816886@nixpkgs.nixlore.dev>
In-Reply-To: <83605.patch.e3fb3b0f6379@nixpkgs.nixlore.dev>
References: <83605@nixpkgs.nixlore.dev> <83605.patch.e3fb3b0f6379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83605#discussion_r402816886
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -383,11 +383,20 @@ stdenv.mkDerivation ({
>        mv tmp "$d"
>      done
>  
> -    for d in $(grep '^dynamic-library-dirs:' "$packageConfDir"/* | cut -d' ' -f2- | tr ' ' '\n' | sort -u); do
> -      for lib in "$d/"*.{dylib,so}; do
> -        ln -s "$lib" "$dynamicLinksDir"
> +    listDynamicLinks () {

Could you add a comment on this function explaining what it is doing (and why it is needed)?
