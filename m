From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sagittarius-scheme: init at 0.9.6
Date: Sun, 04 Aug 2019 06:39:29 +0000
Message-ID: <65853.rc310372592@nixpkgs.nixlore.dev>
In-Reply-To: <65853.rc310367298@nixpkgs.nixlore.dev>
References: <65853@nixpkgs.nixlore.dev> <65853.rc310367298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65853#discussion_r310372592
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sagittarius-scheme/default.nix b/pkgs/development/compilers/sagittarius-scheme/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +in stdenv.mkDerivation {
> +  name = "sagittarius-scheme-${version}";
> +  src = fetchurl {
> +    url = "https://bitbucket.org/ktakashi/sagittarius-scheme/downloads/sagittarius-${version}.tar.gz";
> +    sha256 = "03nvvvfd4gdlvq244zpnikxxajp6w8jj3ymw4bcq83x7zilb2imr";
> +  };
> +  preBuild = ''
> +           export LD_LIBRARY_PATH="$(pwd)/build"

Sorry, I will add a comment in the file, though the reason is we (Nix's cmake tooling) skip adding rpaths during build (`-DCMAKE_SKIP_BUILD_RPATH=ON`) and build of Sagittarius involves building a binary executable `sagittarius` (which is linked to its own `libsagittarius.so`) and is then required to be executed to process couple of Scheme files, and dies due to not being able to resolve `libsagittarius.so` library (in the absence of `LD_LIBRARY_PATH` or `rpath`).
