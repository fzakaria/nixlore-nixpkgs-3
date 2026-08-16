From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Sun, 16 Aug 2026 21:18:51 +0000
Message-ID: <553364.rc3792842014@nixpkgs.nixlore.dev>
In-Reply-To: <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r3792842014
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260816211851.GhIf53_Z4d0kG-f8Gi8Swlzbk8l0j8d6a17bh-mlxaI@z>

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

I like the fold/algebra pattern, but it's a very _closed for extension_ kind of thing, whereas types are meant to be _open for extension_, so I think we should keep this hidden away in a let binding so that we don't end up breaking other people's code.
