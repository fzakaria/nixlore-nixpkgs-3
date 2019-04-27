From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glulxe: init at 0.5.4
Date: Sat, 27 Apr 2019 06:57:51 +0000
Message-ID: <60302.rc279145813@nixpkgs.nixlore.dev>
In-Reply-To: <60302.patch.2654525c0fa7@nixpkgs.nixlore.dev>
References: <60302@nixpkgs.nixlore.dev> <60302.patch.2654525c0fa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60302#discussion_r279145813
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/glulxe/default.nix b/pkgs/games/glulxe/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  configurePhase = ''
> +  substituteInPlace Makefile \
> +    --replace "#GLKINCLUDEDIR = ../glkterm" "GLKINCLUDEDIR = ../glkterm" \
> +    --replace "#GLKLIBDIR = ../glkterm" "GLKLIBDIR = ../glkterm" \
> +    --replace "#GLKMAKEFILE = Make.glkterm" "GLKMAKEFILE = Make.glkterm"
> +
> +    cd ../glkterm
> +    make

Why is make invoked in the configure phase? I suppose you want to invoke it in the build phase? In that case, use `preBuild` and `postBuild` to change folder, and keep the default `buildPhase`, to ensure `make` gets invoked with `makeFlags` etc.
