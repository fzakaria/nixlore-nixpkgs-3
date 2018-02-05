From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell modules: Make 17.09 forwards compatible
Date: Mon, 05 Feb 2018 14:41:14 +0000
Message-ID: <34557.rc165990095@nixpkgs.nixlore.dev>
In-Reply-To: <34557.rc165950823@nixpkgs.nixlore.dev>
References: <34557@nixpkgs.nixlore.dev> <34557.rc165950823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34557#discussion_r165990095
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
> @@ -6,6 +6,7 @@
>  , initialPackages ? import ./initial-packages.nix
>  , configurationCommon ? import ./configuration-common.nix
>  , configurationNix ? import ./configuration-nix.nix
> +, ...

I am sorry, but that is not what I meant. Please don't accept `...` arguments *at all*. I don't want any of these functions to take random arguments without an error.
