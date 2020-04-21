From: "andys8" <andys8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Haskell: apply-refact version has to match ghc
Date: Tue, 21 Apr 2020 19:52:21 +0000
Message-ID: <85617.rc412446761@nixpkgs.nixlore.dev>
In-Reply-To: <85617.rc411809769@nixpkgs.nixlore.dev>
References: <85617@nixpkgs.nixlore.dev> <85617.rc411809769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85617#discussion_r412446761
X-GitHub-Login: andys8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
> @@ -91,4 +91,7 @@ self: super: {
>    # ghc versions prior to 8.8.x needs additional dependency to compile successfully.
>    ghc-lib-parser-ex = addBuildDepend super.ghc-lib-parser-ex self.ghc-lib-parser;
>  
> +  # Only 0.6 is compatible with ghc 8.6 https://hackage.haskell.org/package/apply-refact/changelog
> +  apply-refact = super.apply-refact_0_6_0_0;

Thanks for the feedback. I tried to integrate it. Is the automatic generation of packages working on `haskell-updates` only or on forks of it, too?
