From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Fri, 14 Jul 2017 00:29:16 +0000
Message-ID: <27319.rc127363181@nixpkgs.nixlore.dev>
In-Reply-To: <27319.rc127363047@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev> <27319.rc127363047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#discussion_r127363181
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -109,12 +196,34 @@ rec {
> [...]
> +
> +
> +  # Like `callPackageWith`, but provides the function with the `self`
> +  # argument. `fn` is called with the new `self` whenever an override
> +  # or extension is added.
> +  callPackageWithSelfWith = autoArgs: fn: args:
> +    let f = if builtins.isFunction fn then fn else import fn;
> +    in callPackageCommon (builtins.functionArgs f) autoArgs (iself: args: _: f args iself ) args;

I don't know if that's true. It definitely needs the final output for the scope, which is sort of expected to be the same thing as the `self` in the extensions chain.
