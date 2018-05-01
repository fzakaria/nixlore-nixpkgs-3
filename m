From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] harfbuzz: add CoreText support for darwin
Date: Tue, 01 May 2018 15:33:19 +0000
Message-ID: <39502.rc185250417@nixpkgs.nixlore.dev>
In-Reply-To: <39502.patch.10267bfc9073@nixpkgs.nixlore.dev>
References: <39502@nixpkgs.nixlore.dev> <39502.patch.10267bfc9073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39502#discussion_r185250417
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
> @@ -1,5 +1,7 @@
>  { stdenv, fetchurl, pkgconfig, glib, freetype, cairo, libintl
>  , icu, graphite2, harfbuzz # The icu variant uses and propagates the non-icu one.
> +, ApplicationServices, CoreText
> +, withCoreText ? false

Also see `withApple' in #39580.
