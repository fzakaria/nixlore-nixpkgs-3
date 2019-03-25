From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iputils: 20180629 -> 20190324
Date: Mon, 25 Mar 2019 20:52:52 +0000
Message-ID: <58215.rc268845921@nixpkgs.nixlore.dev>
In-Reply-To: <58215.patch.b6e50e49216a@nixpkgs.nixlore.dev>
References: <58215@nixpkgs.nixlore.dev> <58215.patch.b6e50e49216a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58215#discussion_r268845921
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iputils/default.nix b/pkgs/os-specific/linux/iputils/default.nix
> @@ -21,63 +22,26 @@ in stdenv.mkDerivation {
> [...]
> -      --replace "http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl" "${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl"
> -    for xmlFile in doc/*.xml; do
> -      substituteInPlace $xmlFile \
> -        --replace "http://www.oasis-open.org/docbook/xml/4.4/docbookx.dtd" "${docbook_xml_dtd_44}/xml/dtd/docbook/docbookx.dtd"
> -    done
> -  '';
> +  # ninfod cannot be build with nettle yet:
> +  patches = [ ./build-ninfod-with-openssl.patch ./tracepath-fix-build-with-musl.patch ]

Can you make this one line per patch? This will cause ugly diffs.
