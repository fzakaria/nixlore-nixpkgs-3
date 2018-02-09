From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffpdf: move to using qt5
Date: Fri, 09 Feb 2018 13:05:25 +0000
Message-ID: <34676.rc167221963@nixpkgs.nixlore.dev>
In-Reply-To: <34676.patch.2286c9b31568@nixpkgs.nixlore.dev>
References: <34676@nixpkgs.nixlore.dev> <34676.patch.2286c9b31568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34676#discussion_r167221963
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/diffpdf/default.nix b/pkgs/applications/misc/diffpdf/default.nix
> @@ -9,19 +9,26 @@ stdenv.mkDerivation rec {
> [...]
> +    substituteInPlace diffpdf.pro --replace @@NIX_POPPLER_QT5@@ ${poppler_qt5.dev}
>      lrelease diffpdf.pro
>    '';
>  
>    installPhase = ''
>      mkdir -p $out/bin $out/share/man/man1
>  
> +    find

Whoops :innocent: .  Will fix shortly.
