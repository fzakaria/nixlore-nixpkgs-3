From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Wed, 19 Aug 2026 13:10:26 +0000
Message-ID: <553364.rc3813247823@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc3792842014@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc3792842014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r3813247823
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260819131026.psqxvNqkuwVX_aNeqCYcwVsdAc-6bEqbNKLSzwnReCI@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +564,100 @@ rec {
> [...]
> +              (renderOptionValue (opt.defaultText or opt.default or opt.type.emptyValue.value));
> +        }
> +    // optionalAttrs (opt ? relatedPackages && opt.relatedPackages != null) {
> +      inherit (opt) relatedPackages;
> +    };
> +
> +  # Generic traversal algebra over a module option attribute set hierarchy.
> +  foldOptionSet =

@roberth in the above commit, I made it extensible but still public

This would be exactly what's needed for https://github.com/Malix-Labs/Nix_Schemas-Evaluator , for example
