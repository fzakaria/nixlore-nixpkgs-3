From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix OfBorg CI
Date: Fri, 28 Feb 2020 23:54:19 +0000
Message-ID: <81334.rc385973525@nixpkgs.nixlore.dev>
In-Reply-To: <81334.rc385971512@nixpkgs.nixlore.dev>
References: <81334@nixpkgs.nixlore.dev> <81334.rc385971512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81334#discussion_r385973525
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -48,6 +48,17 @@ self: super: {
> [...]
>  
> +  ShellCheck = overrideCabal super.ShellCheck (drv: {
> +    patches = [
> +      # cabal 3.0 support
> +      ( pkgs.fetchpatch {
> +        url = "https://github.com/koalaman/shellcheck/commit/2c026f1ec7c205c731ff2a0ccd85365f37245.patch";
> +        sha256 = "0z6yf350ngr6rwfkvdy670c476fgzj8a0n4ppdm1xr8r1lij7sfz";
> +        excludes = [ "Dockerfile" ];

Yeah, oops. Builds fine.

```
[3 built]
https://github.com/NixOS/nixpkgs/pull/81334
1 package marked as broken and skipped:
shellinabox

2 package built:
nix-info-tested shellcheck
```
