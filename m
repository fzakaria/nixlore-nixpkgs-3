From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.cord-nvim: add patch for upstream fix
Date: Fri, 25 Dec 2026 17:22:15 +0000
Message-ID: <607293.rc5056267870@nixpkgs.nixlore.dev>
In-Reply-To: <607293.patch.1862c0691513@nixpkgs.nixlore.dev>
References: <607293@nixpkgs.nixlore.dev> <607293.patch.1862c0691513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607293#discussion_r5056267870
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225172215.Jc5XAecAA8Shs_BUsw5Ukp082OjSAPrmQfiVxCKqu8k@z>

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
> @@ -26,6 +26,14 @@ let
> [...]
>  
> +    # Temporary patch for this PR:
> +    # `https://github.com/vyfor/cord.nvim/pull/365`
> +    #
> +    # Should be dropped on next release.
> +    patches = [
> +      ./cord-nvim-unreachable.patch
> +    ];

```suggestion
    patches = [
      # fix: build error because of From<ParseError> impl
      # https://github.com/vyfor/cord.nvim/pull/365
      # Remove on next release
      (fetchpatch {
        url = "https://github.com/vyfor/cord.nvim/commit/f76c0b5673ce4ef32bf8ca52974ae7f3a98b6948.patch";
        hash = "";
      })
    ];
```
