From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchcargo: use flat tar.gz file for vendored src instead of recursive hash dir
Date: Mon, 03 Feb 2020 12:36:48 +0000
Message-ID: <78501.rc374078308@nixpkgs.nixlore.dev>
In-Reply-To: <78501.patch.2115a2037cb8@nixpkgs.nixlore.dev>
References: <78501@nixpkgs.nixlore.dev> <78501.patch.2115a2037cb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78501#discussion_r374078308
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -95,14 +98,13 @@ stdenv.mkDerivation (args // {
>      ''}
>      EOF
>  
> -    unset cargoDepsCopy
>      export RUST_LOG=${logLevel}
> -  '' + stdenv.lib.optionalString verifyCargoDeps ''
> -    if ! diff source/Cargo.lock $cargoDeps/Cargo.lock ; then
> +  '' + stdenv.lib.optionalString (!legacyCargoFetcher) ''

```suggestion
  '' + stdenv.lib.optionalString (cargoDeps.passthru ? checker) cargoDeps.passthru.checker 
```
This is just an idea I want to mention, it doesn't need to be acted upon.

If that code was moved to the fetcher, it would allow to pass `cargoDeps` to the buildRustPackage and make this whole thing more composable. Right now the arguments to buildRustPackage contain both arguments for it and the fetcher which makes it quite wide. By separating the cargoDeps it would allow for example to change the compression of the deps in a local development scenario.

It's just an idea. It also has downsides since some of the arguments like the `src` are currently shared.
