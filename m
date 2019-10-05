From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskellPackages.OpenAL: link with the OpenAL framework on Darwin
Date: Sat, 05 Oct 2019 19:42:40 +0000
Message-ID: <70150.rc331759527@nixpkgs.nixlore.dev>
In-Reply-To: <70150.rc331600829@nixpkgs.nixlore.dev>
References: <70150@nixpkgs.nixlore.dev> <70150.rc331600829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70150#discussion_r331759527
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

Yes, you are right. This is an unexpected consequence of the way Nix casts lists into a string by concatenating the individual elements cast to a string. In this particular case, that gives a usable result, i.e. the  `[pkg]` ends up being essentially the same thing as `pkg` (which is what we really want here). It's kind of unfortunate that this bogus code still gives a correct result, mostly due to chance. It's on those occasions where one would really like Nix to have a type system.
