From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update lilypond*
Date: Tue, 11 Jun 2019 16:49:08 +0000
Message-ID: <62937.rc292557240@nixpkgs.nixlore.dev>
In-Reply-To: <62937.patch.900be2740391@nixpkgs.nixlore.dev>
References: <62937@nixpkgs.nixlore.dev> <62937.patch.900be2740391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62937#discussion_r292557240
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lilypond/with-fonts.nix b/pkgs/misc/lilypond/with-fonts.nix
> @@ -1,35 +1,18 @@
> [...]
> -  installPhase = ''
> -    local fontsdir=$out/share/lilypond/${lilypond.version}/fonts
> +stdenv.lib.appendToName "with-fonts" (symlinkJoin {
> +  inherit (lilypond) meta name version ;
>  
> -    install -m755 -d $fontsdir/otf
> -    install -m755 -d $fontsdir/svg
> +  paths = [ lilypond ];

I forgot `++ fonts` here...
