From: "puckipedia" <puckipedia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] frozen-bubble: init at 2.212
Date: Wed, 23 Oct 2019 18:47:10 +0000
Message-ID: <71814.rc338218549@nixpkgs.nixlore.dev>
In-Reply-To: <71814.patch.0b3a34f4bb9e@nixpkgs.nixlore.dev>
References: <71814@nixpkgs.nixlore.dev> <71814.patch.0b3a34f4bb9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71814#discussion_r338218549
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

Yeah, `(perlPackages.AlienSDL)/lib/perl5/site_perl/5.30.0/Alien/SDL/ConfigData.pm` has `'script' => 'sdl-config'` instead of a full path.
