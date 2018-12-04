From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmp: don't use uname to detect system features
Date: Tue, 04 Dec 2018 18:35:33 +0000
Message-ID: <51515.rc238786019@nixpkgs.nixlore.dev>
In-Reply-To: <51515.patch.3e948470227c@nixpkgs.nixlore.dev>
References: <51515@nixpkgs.nixlore.dev> <51515.patch.3e948470227c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51515#discussion_r238786019
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gmp/5.1.x.nix b/pkgs/development/libraries/gmp/5.1.x.nix
> @@ -31,15 +31,12 @@ let self = stdenv.mkDerivation rec {
>      (stdenv.lib.enableFeature (!stdenv.isSunOS && stdenv.hostPlatform.isx86) "fat")
>    ] ++ optional (cxx && stdenv.isDarwin) "CPPFLAGS=-fexceptions"
>      ++ optional (stdenv.isDarwin && stdenv.is64bit) "ABI=64"
> +    # The config.guess in GMP tries to runtime-detect various
> +    # ARM optimization flags via /proc/cpuinfo (and is also
> +    # broken on multicore CPUs). Avoid this impurity.
> +    ++ optional stdenv.buildPlatform.isAarch32 "--build=${stdenv.buildPlatform.config}"

I think this can be enabled for all builds. cc @matthewbauer
