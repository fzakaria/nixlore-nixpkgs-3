From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] haskell generic-builder: Use strictDeps always
Date: Fri, 22 Jun 2018 19:24:50 +0000
Message-ID: <41420.rc197546053@nixpkgs.nixlore.dev>
In-Reply-To: <41420.patch.9ed54a38bd9f@nixpkgs.nixlore.dev>
References: <41420@nixpkgs.nixlore.dev> <41420.patch.9ed54a38bd9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41420#discussion_r197546053
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1045,12 +1045,12 @@ self: super: {
> [...]
>    github-backup = doJailbreak super.github-backup;
>  
> -  # Work around large number of repeated arguments
> -  # https://github.com/NixOS/nixpkgs/issues/40013
> -  taffybar = super.taffybar.overrideDerivation (drv: {
> -    strictDeps = true;
> +  # https://github.com/hspec/hspec/pull/355
> +  hspec-discover_2_5_1 = appendPatch super.hspec-discover_2_5_1 (pkgs.fetchpatch {

I think this needs to be done for hspec-core (and maybe other hspec stuff) as well:

```
ghc: could not execute: hspec-meta-discover
```
