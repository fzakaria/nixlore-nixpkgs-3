From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.makeOverridable: Propagate function arguments
Date: Sat, 21 Sep 2019 21:44:08 +0000
Message-ID: <67809.rc326875446@nixpkgs.nixlore.dev>
In-Reply-To: <67809.patch.a4896cb4aab1@nixpkgs.nixlore.dev>
References: <67809@nixpkgs.nixlore.dev> <67809.patch.a4896cb4aab1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67809#discussion_r326875446
X-GitHub-Login: Profpatsch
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

If `f` was already a functor, we now have multiple levels of nested attrsets with essentially the same information, right? Shouldn’t we check for that?
