From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init ldc at 1.3.0, fix bootstrap dmd build, fix dtools test, run dmd-testsuite in checkPhase and fix Foundation framework
Date: Mon, 28 Aug 2017 11:57:09 +0000
Message-ID: <28635.rc135505885@nixpkgs.nixlore.dev>
In-Reply-To: <28635.patch.8a2a3dad8007@nixpkgs.nixlore.dev>
References: <28635@nixpkgs.nixlore.dev> <28635.patch.8a2a3dad8007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28635#discussion_r135505885
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ldc/default.nix b/pkgs/development/compilers/ldc/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +      export DMD=$PWD/bin/ldc2
> +      # Exclude dmd-testsuite for now because it has problems on Linux and Darwin
> +      ctest -j $NIX_BUILD_CORES -V DMD=$DMD
> +  '';
> +
> +  installPhase = ''
> +    make install
> +  '';

this is the default of `installPhase`
