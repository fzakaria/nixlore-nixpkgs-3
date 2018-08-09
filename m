From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redshift/geoclue/localtime: progress in fixing agent confusion
Date: Thu, 09 Aug 2018 16:02:31 +0000
Message-ID: <44820.rc208987605@nixpkgs.nixlore.dev>
In-Reply-To: <44820.rc208985135@nixpkgs.nixlore.dev>
References: <44820@nixpkgs.nixlore.dev> <44820.rc208985135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44820#discussion_r208987605
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geoclue/default.nix b/pkgs/development/libraries/geoclue/default.nix
> @@ -1,24 +1,29 @@
>  { fetchurl, stdenv, intltool, pkgconfig, gtk-doc, docbook_xsl, docbook_xml_dtd_412, glib, json-glib, libsoup, libnotify, gdk_pixbuf
>  , modemmanager, avahi, glib-networking, wrapGAppsHook, gobjectIntrospection
> -, withDemoAgent ? false
> +# doc build currently seems to be broken
> +, enableDocs ? false
> +, withDemoAgent ? true

`geoclue2.dev` is only used for build, the library is still in out. Maybe we could split `lib` to a separate output. Though building such a small program twice should not really matter.
