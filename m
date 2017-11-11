From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmsx: init at git-2017-11-02
Date: Sat, 11 Nov 2017 22:42:36 +0000
Message-ID: <31184.rc150395284@nixpkgs.nixlore.dev>
In-Reply-To: <31184.rc149976122@nixpkgs.nixlore.dev>
References: <31184@nixpkgs.nixlore.dev> <31184.rc149976122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31184#discussion_r150395284
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/openmsx/default.nix b/pkgs/misc/emulators/openmsx/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, SDL, SDL_image, SDL_ttf
> +, freetype, tcl, zlib
> +}:
> +
> +stdenv.mkDerivation rec {
> +
> +  name = "openmsx-${version}";
> +  version = "git-2017-11-02";

I have talked with the openMSX developers in their IRC channel, and after presenting a bit of NixOS to them, they added a simple patch to make it build under Nix.

Do you think using the patch file is better than the hardcoded git?

https://github.com/openMSX/openMSX/commit/eeb74206ae347a3b17e9b99f91f2b4682c5db22c
