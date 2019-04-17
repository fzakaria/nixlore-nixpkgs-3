From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: pkgsEmscripten: emscripten package set using cross toolchain
Date: Wed, 17 Apr 2019 18:30:03 +0000
Message-ID: <59784.rc276377167@nixpkgs.nixlore.dev>
In-Reply-To: <59784.patch.3844bb75b1d8@nixpkgs.nixlore.dev>
References: <59784@nixpkgs.nixlore.dev> <59784.patch.3844bb75b1d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59784#discussion_r276377167
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/emscripten-adapter.nix b/pkgs/stdenv/emscripten-adapter.nix
> @@ -1,18 +1,14 @@
> [...]
> -  args // 
> -  {
> -
> -  name = "emscripten-${args.name}";
> -  buildInputs = [ emscripten python ] ++ buildInputs;
> -  nativeBuildInputs = [ emscripten python ] ++ nativeBuildInputs;
> +#   name = "emscripten-${args.name}";
> +  buildInputs = (args.buildInputs or []) ++ [ emscripten python ];

These won't cross compile
