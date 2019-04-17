From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: pkgsEmscripten: emscripten package set using cross toolchain
Date: Wed, 17 Apr 2019 18:30:26 +0000
Message-ID: <59784.rc276377303@nixpkgs.nixlore.dev>
In-Reply-To: <59784.patch.3844bb75b1d8@nixpkgs.nixlore.dev>
References: <59784@nixpkgs.nixlore.dev> <59784.patch.3844bb75b1d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59784#discussion_r276377303
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/emscripten-packages.nix b/pkgs/top-level/emscripten-packages.nix
> @@ -1,21 +1,22 @@
> [...]
> +
> +{
> +  stdenv = super.stdenvAdapters.emscriptenAdapter super.stdenv;
> +
> +  json_c = super.json_c.overrideDerivation (old: {
>        nativeBuildInputs = [ autoreconfHook pkgconfig ];
>        propagatedBuildInputs = [ zlib ];
>        buildInputs = old.buildInputs ++ [ automake autoconf ];

Same thing here.
