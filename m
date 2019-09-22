From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.makeOverridable: Propagate function arguments
Date: Sun, 22 Sep 2019 03:54:52 +0000
Message-ID: <67809.rc326882017@nixpkgs.nixlore.dev>
In-Reply-To: <67809.rc326875446@nixpkgs.nixlore.dev>
References: <67809@nixpkgs.nixlore.dev> <67809.rc326875446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67809#discussion_r326882017
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -66,28 +66,31 @@ rec {
>    */
>    makeOverridable = f: origArgs:
>      let
> -      ff = f origArgs;
> +      result = f origArgs;
> +
>        # Creates a functor with the same arguments as f
>        copyArgs = g: lib.setFunctionArgs g (lib.functionArgs f);

Yeah, I just added a new commit that makes `setFunctionArgs` not do unnecessary nesting
