From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Sun, 16 Aug 2026 23:30:24 +0000
Message-ID: <553364.rc3793078197@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc3792842014@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc3792842014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r3793078197
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260816233024.Gff1hWn68D0tM8JSd0bBZxYPVsGpZuWpGxb0-bp2bXM@z>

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

I can think of how to make it "open for extension" but it would more or less become curying
