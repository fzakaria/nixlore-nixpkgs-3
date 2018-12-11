From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ikos: init at 2.1
Date: Tue, 11 Dec 2018 22:53:31 +0000
Message-ID: <51887.rc240822796@nixpkgs.nixlore.dev>
In-Reply-To: <51887.patch.328fbcff60e9@nixpkgs.nixlore.dev>
References: <51887@nixpkgs.nixlore.dev> <51887.patch.328fbcff60e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51887#discussion_r240822796
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/ikos/default.nix b/pkgs/development/tools/analysis/ikos/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  buildInputs = [ cmake boost gmp llvmPackages_7.clang llvmPackages_7.llvm sqlite python ocamlPackages.apron mpfr ppl doxygen graphviz ];
> +
> +  cmakeFlags = "-DAPRON_ROOT=${ocamlPackages.apron}";
> +
> +  postBuild = "make doc";
> +
> +  # doCheck = true;

Why is this commented out?
