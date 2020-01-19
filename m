From: "Holi0317" <Holi0317@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-rime: Init at 1.4.0
Date: Sun, 19 Jan 2020 14:44:56 +0000
Message-ID: <77877.rc368299370@nixpkgs.nixlore.dev>
In-Reply-To: <77877.rc368299237@nixpkgs.nixlore.dev>
References: <77877@nixpkgs.nixlore.dev> <77877.rc368299237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77877#discussion_r368299370
X-GitHub-Login: Holi0317
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  # FIXME: Replace brise (deprecated) with rime/plum
> +  buildInputs = [ pkgconfig cmake librime ibus libnotify brise ];
> +
> +  # cmake cannont automatically find our nonstandard brise install location
> +  cmakeFlags = [ "-DRIME_DATA_DIR=${brise}/share/rime-data" ];
> +
> +  # Copied from Makefile as cmake will override it
> +  installPhase = ''

The repo (ibus-rime) provides install target in the hand-written Makefile instead of defining it in CMake.

So 've got to copy that script out

Maybe I'll make a PR to it later
