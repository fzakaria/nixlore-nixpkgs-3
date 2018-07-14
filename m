From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: fix darwin build
Date: Sat, 14 Jul 2018 14:55:43 +0000
Message-ID: <43526.rc202517075@nixpkgs.nixlore.dev>
In-Reply-To: <43526.patch.43751fc3372c@nixpkgs.nixlore.dev>
References: <43526@nixpkgs.nixlore.dev> <43526.patch.43751fc3372c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43526#discussion_r202517075
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/z3/default.nix b/pkgs/applications/science/logic/z3/default.nix
> @@ -27,9 +27,9 @@ stdenv.mkDerivation rec {
>      mv $out/lib          $lib/lib
>      mv $out/include      $dev/include
>  
> -    # clean up a copy of libz3.so and symlink it instead
> -    rm $python/${python.sitePackages}/z3/lib/libz3.so
> -    ln -s $lib/lib/libz3.so $python/${python.sitePackages}/z3/lib/libz3.so

We have `hostPlatform.extensions.sharedLibrary` to handle conditional like this.
