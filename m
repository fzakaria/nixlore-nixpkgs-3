From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc841 | hpack: SMP fix unmerged
Date: Mon, 26 Feb 2018 19:13:55 +0000
Message-ID: <35661.rc170702845@nixpkgs.nixlore.dev>
In-Reply-To: <35661.patch.f5858af1bc49@nixpkgs.nixlore.dev>
References: <35661@nixpkgs.nixlore.dev> <35661.patch.f5858af1bc49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35661#discussion_r170702845
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix
> @@ -385,6 +385,23 @@ self: super: {
>      };
>    });
>  
> +  ## Unmerged.  PR: https://github.com/sol/hpack/pull/277
> +  ## Issue: https://github.com/sol/hpack/issues/276
> +  hpack = overrideCabal super.hpack (drv: {

Using `hpack_0_27_0` would not fix that issue?
