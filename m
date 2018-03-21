From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easystroke: init at 0.6.0-9-gf7c1614
Date: Wed, 21 Mar 2018 05:47:02 +0000
Message-ID: <37353.rc175988575@nixpkgs.nixlore.dev>
In-Reply-To: <37353.patch.720d8a488f0e@nixpkgs.nixlore.dev>
References: <37353@nixpkgs.nixlore.dev> <37353.patch.720d8a488f0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37353#discussion_r175988575
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/easystroke/default.nix b/pkgs/applications/misc/easystroke/default.nix
> @@ -0,0 +1,55 @@
> [...]
> + xorg, help2man, intltool, libsigcxx, gcc7, wrapGAppsHook}: 
> +
> +with stdenv.lib;
> +
> +let
> +  version = "0.6.0-9-gf7c1614";
> +in stdenv.mkDerivation {
> +  name = "easystroke-${version}";

According to our naming guide (https://nixos.org/nixpkgs/manual/#sec-package-naming) the package name should probably be (final form after evaluation): `easystroke-unstable-2000-01-31` (with correct date)
