From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] udisks 2.1.6 -> 2.7.6
Date: Sun, 10 Jun 2018 16:55:41 +0000
Message-ID: <41723.rc194263509@nixpkgs.nixlore.dev>
In-Reply-To: <41723.rc194251476@nixpkgs.nixlore.dev>
References: <41723@nixpkgs.nixlore.dev> <41723.rc194251476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41723#discussion_r194263509
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/udisks/2-default.nix b/pkgs/os-specific/linux/udisks/2-default.nix
> @@ -1,43 +1,55 @@
> [...]
> -  '' + stdenv.lib.optionalString stdenv.hostPlatform.isMusl ''
> -      substituteInPlace udisks/udisksclient.c \
> -        --replace 'defined( __GNUC_PREREQ)' 1 \
> -        --replace '__GNUC_PREREQ(4,6)' 1
> -  '';
> +  nativeBuildInputs = [
> +    pkgconfig gnome3.gnome-common libtool intltool gobjectIntrospection
> +    gtk-doc libxslt docbook_xml_dtd_412 docbook_xml_dtd_43 docbook_xsl

Yes, manpages use 4.3 but devdoc uses 4.1.2.
