From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-closure: needs build system mkdir and jq
Date: Thu, 05 Jul 2018 01:03:18 +0000
Message-ID: <42794.rc200214653@nixpkgs.nixlore.dev>
In-Reply-To: <42794.rc199855579@nixpkgs.nixlore.dev>
References: <42794@nixpkgs.nixlore.dev> <42794.rc199855579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42794#discussion_r200214653
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/closure-info.nix b/pkgs/build-support/closure-info.nix
> @@ -4,7 +4,7 @@
>  # "nix-store --load-db" and "nix-store --register-validity
>  # --hash-given".
>  
> -{ stdenv, coreutils, jq }:
> +{ stdenv, coreutils, jq, buildPackages }:

If we were to do
```
nativeBuildInputs = [ jq, coreutils];
```

it would indeed happen automatically, due to the very magical and aweful "`callPackage` + `mkDerivation` splicing" we do. Without that, however, one needs use pick `buildPackages` by hand.
