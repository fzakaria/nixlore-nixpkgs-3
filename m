From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxMac: fixed main compile on 10.6
Date: Mon, 26 Dec 2016 12:05:31 +0000
Message-ID: <21410.rc93863178@nixpkgs.nixlore.dev>
In-Reply-To: <21410.patch.21bf5c4865e0@nixpkgs.nixlore.dev>
References: <21410@nixpkgs.nixlore.dev> <21410.patch.21bf5c4865e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21410#discussion_r93863178
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxGTK-2.8/default.nix b/pkgs/development/libraries/wxGTK-2.8/default.nix
> @@ -1,6 +1,7 @@
>  { stdenv, fetchurl, pkgconfig, gtk2, libXinerama, libSM, libXxf86vm, xf86vidmodeproto
>  , gstreamer, gst_plugins_base, GConf, libX11, cairo
> -, withMesa ? true, mesa ? null, compat24 ? false, compat26 ? true, unicode ? true,
> +, withMesa ? true, mesa ? null, compat24 ? false, compat26 ? true, unicode ? true
> +, Carbon ? null, Cocoa ? null, CoreServices

You didn't add a default value for CoreServices, but this isn't really necessary. If those are not evaluated in the derivation it's fine to pass those around on other platforms.
