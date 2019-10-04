From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskellPackages.OpenAL: link with the OpenAL framework on Darwin
Date: Fri, 04 Oct 2019 17:10:30 +0000
Message-ID: <70150.rc331600829@nixpkgs.nixlore.dev>
In-Reply-To: <70150.patch.7c4b7b83fe41@nixpkgs.nixlore.dev>
References: <70150@nixpkgs.nixlore.dev> <70150.patch.7c4b7b83fe41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70150#discussion_r331600829
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -99,6 +99,9 @@ self: super: builtins.intersectAttrs super {
>  
>    niv = enableSeparateBinOutput super.niv;
>  
> +  # Ensure the necessary frameworks for Darwin.
> +  OpenAL = addExtraLibrary super.OpenAL (pkgs.lib.optional pkgs.stdenv.isDarwin [ pkgs.darwin.apple_sdk.frameworks.OpenAL ]);

The difference between `optionals` and `optional` is that the former takes a list argument whereas the latter takes an `element`. Just changing the name of the function won't result in valid code. You have to adapt your arguments, too. You'll notice what I mean when you, like, *test* the patch you're submitting.

Also, if you want to pass a list of dependencies here, then you'll need to use `addExtraLibraries` instead.
