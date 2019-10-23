From: "puckipedia" <puckipedia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] frozen-bubble: init at 2.212
Date: Wed, 23 Oct 2019 18:35:28 +0000
Message-ID: <71814.rc338213021@nixpkgs.nixlore.dev>
In-Reply-To: <71814.patch.0b3a34f4bb9e@nixpkgs.nixlore.dev>
References: <71814@nixpkgs.nixlore.dev> <71814.patch.0b3a34f4bb9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71814#discussion_r338213021
X-GitHub-Login: puckipedia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -210,6 +210,31 @@ let
> [...]
> +    installPhase = ''
> +      runHook preInstall
> +      ./Build install --prefix $out
> +      runHook postInstall
> +    '';
> +
> +    buildInputs = [ ArchiveExtract ArchiveZip ModuleBuild TextPatch pkgs.SDL ];
> +    SDL_INST_DIR = pkgs.SDL.dev;

It does compile, but the config will contain `sdl-config` instead of `/nix/store/XXXXX/bin/sdl-config`, has been my experience, I'll double check if that's still the case.
