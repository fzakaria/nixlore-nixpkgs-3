From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iputils: 20180629 -> 20190324
Date: Sun, 24 Mar 2019 21:53:55 +0000
Message-ID: <58224.rc268454841@nixpkgs.nixlore.dev>
In-Reply-To: <58224.patch.4ef5c12cf250@nixpkgs.nixlore.dev>
References: <58224@nixpkgs.nixlore.dev> <58224.patch.4ef5c12cf250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58224#discussion_r268454841
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iputils/default.nix b/pkgs/os-specific/linux/iputils/default.nix
> @@ -21,62 +19,33 @@ in stdenv.mkDerivation {
> [...]
> -    substituteInPlace doc/custom-man.xsl \
> -      --replace "http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl" "${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl"
> -    for xmlFile in doc/*.xml; do
> -      substituteInPlace $xmlFile \
> -        --replace "http://www.oasis-open.org/docbook/xml/4.4/docbookx.dtd" "${docbook_xml_dtd_44}/xml/dtd/docbook/docbookx.dtd"
> +    for f in doc/{custom-man.xsl,meson.build}; do
> +      substituteInPlace $f  \
> +        --replace "http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl" "${docbook5_xsl}/share/xml/docbook-xsl-ns/manpages/docbook.xsl"

Also this should be picked up by libxml/libxslt from XML catalogs, see for example https://github.com/NixOS/nixpkgs/pull/30189
