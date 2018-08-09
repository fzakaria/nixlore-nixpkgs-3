From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redshift/geoclue/localtime: progress in fixing agent confusion
Date: Thu, 09 Aug 2018 15:59:24 +0000
Message-ID: <44820.rc208986523@nixpkgs.nixlore.dev>
In-Reply-To: <44820.rc208985135@nixpkgs.nixlore.dev>
References: <44820@nixpkgs.nixlore.dev> <44820.rc208985135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44820#discussion_r208986523
X-GitHub-Login: michaelpj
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

I can do that, but then we'll build it twice. As is presumably libraries can just depend on `geoclue2.dev`, so I don' think this should affect closure size?
