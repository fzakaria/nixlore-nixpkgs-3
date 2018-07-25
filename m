From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add qcomicbook.
Date: Wed, 25 Jul 2018 12:27:01 +0000
Message-ID: <44074.rc205088422@nixpkgs.nixlore.dev>
In-Reply-To: <44074.patch.c28ab4b4f364@nixpkgs.nixlore.dev>
References: <44074@nixpkgs.nixlore.dev> <44074.patch.c28ab4b4f364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44074#discussion_r205088422
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qcomicbook/default.nix b/pkgs/applications/graphics/qcomicbook/default.nix
> @@ -0,0 +1,45 @@
> +{ stdenv, fetchurl, pkgconfig, cmake, qt5, poppler_qt5 }:
> +
> +with stdenv.lib;
> +
> +let
> +  version = "0.9.1";

It's best practice to define the `version` like this:
```
stdenv.mkDerivation rec {
  name = "qcomicbook-${version}";  
  version = "0.9.1";
  ...
}
```
