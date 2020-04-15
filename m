From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages: Refactor `lib` and expression for related packages
Date: Wed, 15 Apr 2020 19:45:48 +0000
Message-ID: <85324.rc409091545@nixpkgs.nixlore.dev>
In-Reply-To: <85324.patch.b9e9effb442f@nixpkgs.nixlore.dev>
References: <85324@nixpkgs.nixlore.dev> <85324.patch.b9e9effb442f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85324#discussion_r409091545
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/lib.nix b/pkgs/development/compilers/elm/packages/lib.nix
> @@ -0,0 +1,43 @@
> [...]
> +              echo "linking ${binFile module}"
> +              ln -sf ${module}/bin/${binFile module} \
> +                  node_modules/${binFile module}/bin/${binFile module}
> +          '') targets)}
> +        '';
> +      });
> +
> +  patchNpmElm = pkg:

this is pretty stupid name. Ideas are welcome.
