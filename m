From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskellPackages.OpenAL: link with the OpenAL framework on Darwin
Date: Sat, 05 Oct 2019 01:54:11 +0000
Message-ID: <70150.rc331727719@nixpkgs.nixlore.dev>
In-Reply-To: <70150.patch.7c4b7b83fe41@nixpkgs.nixlore.dev>
References: <70150@nixpkgs.nixlore.dev> <70150.patch.7c4b7b83fe41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70150#discussion_r331727719
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -99,6 +99,9 @@ self: super: builtins.intersectAttrs super {
>  
>    niv = enableSeparateBinOutput super.niv;
>  
> +  # Ensure the necessary frameworks for Darwin.
> +  OpenAL = addExtraLibrary super.OpenAL (pkgs.lib.optional pkgs.stdenv.isDarwin pkgs.darwin.apple_sdk.frameworks.OpenAL);

This change should be similar to other changes already in the file:
```suggestion
  OpenAL = if pkgs.stdenv.isDarwin
    then addExtraLibrary super.OpenAL pkgs.darwin.apple_sdk.frameworks.OpenAL
    else super.OpenAL;
```
There is a small problem with the current code:

>  ```nix
> addExtraLibrary super.OpenAL (pkgs.lib.optional pkgs.stdenv.isDarwin pkgs.darwin.apple_sdk.frameworks.OpenAL);
> ```
Here, `addExtraLibrary` wants to take a derivation for its second argument.  (If you grep through the nixpkgs source code for `addExtraLibrary`, you can see that normally it takes things like `udev`, `libpcap`, etc.)

However, the output of `optional` is a list:
```console
$ nix repl '<nixpkgs>'
nix-repl> lib.optional true "foo"
[ "foo" ]
nix-repl> lib.optional false "foo"
[ ]
```
Now, in practice, I think that this still works out.  The derivations passed to `addExtraLibrary` eventually get passed to `buildInputs` for the Haskell package derivation.  Haskell package derivations eventually get built with `stdenv.mkDerivation`, which apparently knows how to deal with inputs in sublists:
```console
$ nix-shell -E 'with (import <nixpkgs> { }); runCommand "dummy" { buildInputs = [ gcc6 ]; } ""' --run 'gcc --version'
gcc (GCC) 6.5.0
$ nix-shell -E 'with (import <nixpkgs> { }); runCommand "dummy" { buildInputs = [ [ gcc6 ] ]; } ""' --run 'gcc --version'
gcc (GCC) 6.5.0
```
However, it is somewhat confusing to rely on this functionality when writing nix code, so it would be best to change the way it is currently written.

-----------------------------------------------------------------------------------------------------------------

As an aside, you could also do the following:

> ```nix
> addExtraLibraries super.OpenAL (pkgs.lib.optional pkgs.stdenv.isDarwin pkgs.darwin.apple_sdk.frameworks.OpenAL);
> ```
This works because `addExtraLibraries` expects a list of derivations as the second argument.

However, personally, I feel that just using an `if` statement is the clearest way to write it.  It is also used in other parts of the file already.
