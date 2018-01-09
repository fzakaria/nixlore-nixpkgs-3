From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Make GHC work on armv7l-linux
Date: Tue, 09 Jan 2018 18:56:20 +0000
Message-ID: <33405.rc160494946@nixpkgs.nixlore.dev>
In-Reply-To: <33405.patch.461139e3fa65@nixpkgs.nixlore.dev>
References: <33405@nixpkgs.nixlore.dev> <33405.patch.461139e3fa65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33405#discussion_r160494946
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/7.10.3.nix b/pkgs/development/compilers/ghc/7.10.3.nix
> @@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
>      ./relocation.patch
>    ];
>  
> -  buildInputs = [ ghc perl libxml2 libxslt docbook_xsl docbook_xml_dtd_45 docbook_xml_dtd_42 hscolour ];
> +  buildInputs = [ ghc perl libxml2 libxslt docbook_xsl docbook_xml_dtd_45 docbook_xml_dtd_42 hscolour ] ++ stdenv.lib.optionals stdenv.isArm [ llvm_35 ];

`targetPlatform.isArm`
