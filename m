From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add support for user-extensible shellHook to haskell.lib.buildStackProject
Date: Mon, 06 Aug 2018 23:55:00 +0000
Message-ID: <44568.rc208061977@nixpkgs.nixlore.dev>
In-Reply-To: <44568.patch.01a8fa1a723c@nixpkgs.nixlore.dev>
References: <44568@nixpkgs.nixlore.dev> <44568.patch.01a8fa1a723c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44568#discussion_r208061977
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-stack-builder.nix b/pkgs/development/haskell-modules/generic-stack-builder.nix
> @@ -33,7 +33,7 @@ in stdenv.mkDerivation (args // {
>    STACK_PLATFORM_VARIANT="nix";
>    STACK_IN_NIX_SHELL=1;
>    STACK_IN_NIX_EXTRA_ARGS = extraArgs;
> -  shellHook = addStackArgsHook;
> +  shellHook = addStackArgsHook + args.shellHook;

Will throw an error when `shellHook` isn't set, so you need `+ args.shellHook or ""`
