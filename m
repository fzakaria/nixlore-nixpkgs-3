From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Haskell: apply-refact version has to match ghc
Date: Wed, 22 Apr 2020 01:08:34 +0000
Message-ID: <85617.rc412595591@nixpkgs.nixlore.dev>
In-Reply-To: <85617.patch.f20acd4a9915@nixpkgs.nixlore.dev>
References: <85617@nixpkgs.nixlore.dev> <85617.patch.f20acd4a9915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85617#discussion_r412595591
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -2358,6 +2358,9 @@ extra-packages:
>    - ansi-terminal == 0.10.3             # required by cabal-plan, and policeman in ghc-8.8.x
>    - aeson-pretty < 0.8                  # required by elm compiler
>    - apply-refact < 0.4                  # newer versions don't work with GHC 8.0.x
> +  - apply-refact == 0.6.0.0             # works with GHC 8.6.x
> +  - apply-refact == 0.7.0.0             # works with GHC 8.8.x
> +  - apply-refact == 0.8.0.0             # works with GHC 8.10.x

```suggestion
  - apply-refact == 0.6.0.0             # works with GHC 8.6.x https://hackage.haskell.org/package/apply-refact/changelog
  - apply-refact == 0.7.0.0             # works with GHC 8.8.x https://hackage.haskell.org/package/apply-refact/changelog
  - apply-refact == 0.8.0.0             # works with GHC 8.10.x https://hackage.haskell.org/package/apply-refact/changelog
```
