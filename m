From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whois: fix darwin build
Date: Thu, 15 Mar 2018 04:14:27 +0000
Message-ID: <37062.rc174673071@nixpkgs.nixlore.dev>
In-Reply-To: <37062.patch.ea1377419c9e@nixpkgs.nixlore.dev>
References: <37062@nixpkgs.nixlore.dev> <37062.patch.ea1377419c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37062#discussion_r174673071
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/whois/default.nix b/pkgs/tools/networking/whois/default.nix
> @@ -18,8 +18,8 @@ stdenv.mkDerivation rec {
>      for i in Makefile po/Makefile; do
>        substituteInPlace $i --replace "prefix = /usr" "prefix = $out"
>      done
> -
> -    substituteInPlace Makefile --replace "DEFS += HAVE_ICONV" "DEFS += HAVE_ICONV\nwhois_LDADD += -liconv"
> +  '' + stdenv.lib.optionalString stdenv.isDarwin ''

Can this be `(stdenv.isDarwin || stdenv.hostPlatform.isMusl)`? Thanks.

(related: #37012)
