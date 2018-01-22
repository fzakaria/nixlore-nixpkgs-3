From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: clean up and fix on Darwin
Date: Mon, 22 Jan 2018 12:24:54 +0000
Message-ID: <34120.rc162922062@nixpkgs.nixlore.dev>
In-Reply-To: <34120.rc162920654@nixpkgs.nixlore.dev>
References: <34120@nixpkgs.nixlore.dev> <34120.rc162920654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34120#discussion_r162922062
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/newsboat/default.nix b/pkgs/applications/networking/feedreaders/newsboat/default.nix
> @@ -12,16 +12,24 @@ stdenv.mkDerivation rec {
> [...]
>      substituteInPlace Makefile --replace "|| true" ""
> +    # Allow other ncurses versions on Darwin
> +    substituteInPlace config.sh \
> +      --replace "ncurses5.4" "ncurses"
>    '';
>  
> -  nativeBuildInputs = [ pkgconfig asciidoc docbook_xml_dtd_45 libxslt docbook_xml_xslt ]
> +  nativeBuildInputs = [ pkgconfig asciidoc docbook_xml_dtd_45 libxslt docbook_xml_xslt libiconv ]

Actually, `iconv.h` is referenced in [utils.cpp](https://github.com/NixOS/nixpkgs/pull/15647/commits/f3a753829d8e385255db2a85ff67798ea34c86fd) so it is a dependency on both, Darwin and Linux.
But maybe it's in one of the dependenies' `propagatedBuildInputs` for Linux only.
