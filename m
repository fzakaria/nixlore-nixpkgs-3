From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Mon, 17 Aug 2026 01:58:42 +0000
Message-ID: <553364.rc3793404709@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc3792842014@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc3792842014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r3793404709
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260817015842.FgivlYI8fZljcs9pn6fTqacRwEkq4KNnux76n0DHc5k@z>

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

See 239bc765f1b9c45374f07c6dde907ccec0b7784b for a way to make it extensible
