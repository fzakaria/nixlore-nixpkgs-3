From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Unbreak ghcide and bump haskell-lsp version
Date: Wed, 11 Dec 2019 01:15:02 +0000
Message-ID: <75449.rc356361205@nixpkgs.nixlore.dev>
In-Reply-To: <75449.patch.09b6fbba69ae@nixpkgs.nixlore.dev>
References: <75449@nixpkgs.nixlore.dev> <75449.patch.09b6fbba69ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75449#discussion_r356361205
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -865,8 +865,8 @@ default-package-overrides:
>    - haskell-gi-base ==0.23.0
>    - haskell-gi-overloading ==1.0
>    - haskell-lexer ==1.0.2
> -  - haskell-lsp ==0.15.0.0
> -  - haskell-lsp-types ==0.15.0.0
> +  - haskell-lsp ==0.17.0.0
> +  - haskell-lsp-types ==0.17.0.0

In general, the Haskell stuff in nixpkgs tracks the latest LTS release.  We don't override these package versions with our own updated versions (since this could break a lot of stuff).

If you look at the top of this list here, you can see that these packages are locked to versions from the latest LTS.  (peti updates these weekly, you can watch live if you're interested: https://www.twitch.tv/peti343)

It appears that the latest version of ghcide requires `haskell-lsp ==0.17.*, haskell-lsp-types ==0.17.*`, which is later than the version from LTS-14.

However, hackage2nix generates the latest versions of packages in the LTS as well, so `haskellPackages.haskell-lsp_0_18_0_0` and `haskellPackages.haskell-lsp-types_0_18_0_0` should be available.

I suggest trying to override ghcide to use these two package versions and then jailbreaking the cabal file.

Here's an example of `hnix` overriding package versions as well as using `doJailbreak`:

https://github.com/NixOS/nixpkgs/blob/63f66812bd263f96ec3c335b4160d8b2a2fe69ad/pkgs/development/haskell-modules/configuration-common.nix#L230-L233

Could you update this PR to remove the above lines from `configuration-hackage2nix.yaml`, and instead adding an entry for `ghcide` to `configuration-common.nix`?
