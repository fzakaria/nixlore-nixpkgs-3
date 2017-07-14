From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Fri, 14 Jul 2017 00:22:16 +0000
Message-ID: <27319.rc127362408@nixpkgs.nixlore.dev>
In-Reply-To: <27319.rc127362292@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev> <27319.rc127362292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#discussion_r127362408
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
> @@ -7,26 +7,24 @@
>  , configurationNix ? import ./configuration-nix.nix
>  }:
>  
> +self: # Provided by `callPackageWithSelf`

Yea. Since `self` becomes the scope for all the packages' `overrideScope`, it needs to support `extend`, thus it needs to be the final output, not the internal one.
