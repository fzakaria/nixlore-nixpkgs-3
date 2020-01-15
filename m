From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-platform: don't build a development binary
Date: Wed, 15 Jan 2020 07:57:16 +0000
Message-ID: <77726.rc366734580@nixpkgs.nixlore.dev>
In-Reply-To: <77726.patch.725fd9feda14@nixpkgs.nixlore.dev>
References: <77726@nixpkgs.nixlore.dev> <77726.patch.725fd9feda14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77726#discussion_r366734580
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bs-platform/build-bs-platform.nix b/pkgs/development/compilers/bs-platform/build-bs-platform.nix
> @@ -35,11 +35,12 @@ stdenv.mkDerivation {
> [...]
> -    node scripts/ninja.js build
> +    # This is an unfortunate name, but it's actually how to build a release
> +    # binary for BuckleScript
> +    node scripts/install.js
>    '';
>  
>    installPhase = ''
> -    node scripts/install.js

ah I see so ~scripts/install.js~ `scripts/ninja.js build` is esentially not needed for production build.
