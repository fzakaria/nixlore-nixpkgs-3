From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add licenses
Date: Fri, 12 Oct 2018 22:04:43 +0000
Message-ID: <48291.rc224926694@nixpkgs.nixlore.dev>
In-Reply-To: <48291.patch.59e9c12db3bc@nixpkgs.nixlore.dev>
References: <48291@nixpkgs.nixlore.dev> <48291.patch.59e9c12db3bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48291#discussion_r224926694
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtkspell/default.nix b/pkgs/development/libraries/gtkspell/default.nix
> @@ -2,16 +2,19 @@
> [...]
>    nativeBuildInputs = [ pkgconfig ];
>    buildInputs = [aspell gtk2 enchant intltool];
>  
> -  meta = {
> -    platforms = stdenv.lib.platforms.unix;
> +  meta = with stdenv.lib; {
> +    description = "Word-processor-style highlighting and replacement of misspelled words";
> +    hompepage = http://gtkspell.sourceforge.net;

eval error because of typo: s/hompepage/homepage
