From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.quazip: fix darwin build
Date: Sat, 18 May 2019 12:15:59 +0000
Message-ID: <61355.rc285340309@nixpkgs.nixlore.dev>
In-Reply-To: <61355.patch.717e1200615f@nixpkgs.nixlore.dev>
References: <61355@nixpkgs.nixlore.dev> <61355.patch.717e1200615f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61355#discussion_r285340309
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quazip/default.nix b/pkgs/development/libraries/quazip/default.nix
> @@ -12,12 +12,15 @@ stdenv.mkDerivation rec {
> [...]
> +  qmakeFlags = [ "quazip" ]
> +    ++ stdenv.lib.optional stdenv.isDarwin [ "LIBS=-lz" ];
>  
> -  meta = {
> +  meta = with stdenv.lib; {
>      description = "Provides access to ZIP archives from Qt programs";
> -    license = stdenv.lib.licenses.gpl2Plus;
> +    license = licenses.gpl2Plus;

```suggestion
    license = licenses.lgpl21Plus;
```
According to https://github.com/stachenov/quazip/blob/master/COPYING and source headers
