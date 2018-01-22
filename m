From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: clean up and fix on Darwin
Date: Mon, 22 Jan 2018 12:30:04 +0000
Message-ID: <34120.rc162923143@nixpkgs.nixlore.dev>
In-Reply-To: <34120.rc162920654@nixpkgs.nixlore.dev>
References: <34120@nixpkgs.nixlore.dev> <34120.rc162920654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34120#discussion_r162923143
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

Oh I see, `libiconv` is not needed on Linux because it is part of the standard library. Fixing it :)
