From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Enable multiple outputs for haskell packages.
Date: Sun, 30 Jul 2017 08:32:17 +0000
Message-ID: <27209.rc130236623@nixpkgs.nixlore.dev>
In-Reply-To: <27209.patch.8c642d593790@nixpkgs.nixlore.dev>
References: <27209@nixpkgs.nixlore.dev> <27209.patch.8c642d593790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27209#discussion_r130236623
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/7.10.2.nix b/pkgs/development/compilers/ghc/7.10.2.nix
> @@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
>      sha256 = "1x8m4rp2v7ydnrz6z9g8x7z3x3d3pxhv2pixy7i7hkbqbdsp7kal";
>    };
>  
> -  buildInputs = [ ghc perl libxml2 libxslt docbook_xsl docbook_xml_dtd_45 docbook_xml_dtd_42 hscolour ];
> +  buildInputs = [ ghc perl libxml2 libxslt docbook_xsl docbook_xml_dtd_45 docbook_xml_dtd_42 hscolour.bin ];

All those accesses to `.bin` should be replaced by use of `getBin`. These variables are function arguments, so we really don't know what kind of derivation will be passed there and cannot rely on the fact that the `bin` output actually exists. People might call this derivation passing `hscolour.bin` for all we know.
