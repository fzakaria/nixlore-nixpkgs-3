From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sagittarius-scheme: init at 0.9.6
Date: Sun, 04 Aug 2019 17:55:59 +0000
Message-ID: <65853.rc310397386@nixpkgs.nixlore.dev>
In-Reply-To: <65853.rc310367298@nixpkgs.nixlore.dev>
References: <65853@nixpkgs.nixlore.dev> <65853.rc310367298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65853#discussion_r310397386
X-GitHub-Login: aanderse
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

OK. Please keep indentation consistent at 2 spaces per level.
