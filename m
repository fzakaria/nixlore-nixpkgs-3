From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages: Refactor `lib` and expression for related packages
Date: Thu, 16 Apr 2020 07:43:54 +0000
Message-ID: <85324.rc409347650@nixpkgs.nixlore.dev>
In-Reply-To: <85324.rc409091545@nixpkgs.nixlore.dev>
References: <85324@nixpkgs.nixlore.dev> <85324.rc409091545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85324#discussion_r409347650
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

this is specific to `elm` package as a npm dependecy. Essentially just this https://www.npmjs.com/search?q=elm. I think calling it `nodeModules` might be too vague.

what about `patchNodeElm`?
