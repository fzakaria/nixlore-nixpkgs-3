From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galario: init at 1.2.1
Date: Sun, 29 Dec 2019 18:13:10 +0000
Message-ID: <63853.rc361864776@nixpkgs.nixlore.dev>
In-Reply-To: <63853.patch.8b976dbdb1d4@nixpkgs.nixlore.dev>
References: <63853@nixpkgs.nixlore.dev> <63853.patch.8b976dbdb1d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63853#discussion_r361864776
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/galario/default.nix b/pkgs/development/libraries/galario/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    sha256 = "1akz7md7ly16a89zr880c265habakqdg9sj8iil90klqa0i21w6g";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ fftw fftwFloat ]
> +    ++ stdenv.lib.optional enablePython pythonPackages.python
> +    ++ stdenv.lib.optional stdenv.isDarwin llvmPackages.openmp

```suggestion
    ++ stdenv.lib.optional stdenv.cc.isClang llvmPackages.openmp
```
