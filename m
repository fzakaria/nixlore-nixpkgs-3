From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: include pkgconfig files
Date: Sun, 22 Sep 2019 08:38:25 +0000
Message-ID: <68927.rc326889755@nixpkgs.nixlore.dev>
In-Reply-To: <68927.rc326816753@nixpkgs.nixlore.dev>
References: <68927@nixpkgs.nixlore.dev> <68927.rc326816753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68927#discussion_r326889755
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -87,10 +109,4 @@ stdenvNoCC.mkDerivation (rec {
> [...]
>      maintainers = [ maintainers.bhipple ];
>    };
> - } // stdenvNoCC.lib.optionalAttrs stdenvNoCC.isLinux {
> -  # Since on Linux binaries are unmodified, we can make them
> -  # fixed-output derivations.
> -	outputHashAlgo = "sha256";
> -	outputHashMode = "recursive";
> -	outputHash = "101krzh2mjbfx8kvxim2zphdvgg7iijhbf9xdz3ad3ncgybxbdvw";

I am not how to do this. When I use `fakeSha256`, I just get the error:

```
error: path '/nix/store/kf5853mw8lgvhzhq4cm1y3p7k30f2b0a-mkl-2019.3.199' is not valid
```

Not the expected/actual hash you normally get with an incorrect hash for a fixed-output derivation. If I remove the lines that install the pkgconfig files, I do actually get a hash mismatch again.

As far as I understand, the difference is because it is not a fixed-output derivation anymore. The pkgconfig files contain the store path of the MKL library directory. Wouldn't these change with changes change to `stdenvNoCC`?
