From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libargon2: fixed cross-compilation
Date: Wed, 28 Aug 2019 16:33:01 +0000
Message-ID: <67490.rc318679204@nixpkgs.nixlore.dev>
In-Reply-To: <67490.patch.06073ae7df9f@nixpkgs.nixlore.dev>
References: <67490@nixpkgs.nixlore.dev> <67490.patch.06073ae7df9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67490#discussion_r318679204
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libargon2/default.nix b/pkgs/development/libraries/libargon2/default.nix
> @@ -11,18 +11,22 @@ stdenv.mkDerivation rec {
> [...]
>  
> -    make install PREFIX=$out LIBRARY_REL=lib
> -    ln -s $out/lib/libargon2.so $out/lib/libargon2.so.0
> -    runHook postInstall
> -  '';
> +  # Fix cross-compilation
> +  makeFlags = [
> +    "AR=${stdenv.cc.targetPrefix}ar"

```suggestion
    "AR=${stdenv.cc.targetPrefix}ar" # Fix cross-compilation
```
