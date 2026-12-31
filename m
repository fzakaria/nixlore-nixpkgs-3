From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: enable zstd support
Date: Thu, 31 Dec 2026 23:33:00 +0000
Message-ID: <543183.rc5113483339@nixpkgs.nixlore.dev>
In-Reply-To: <543183.rc4779672506@nixpkgs.nixlore.dev>
References: <543183@nixpkgs.nixlore.dev> <543183.rc4779672506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543183#discussion_r5113483339
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -522,6 +524,10 @@ stdenv.mkDerivation (
>          # multiple targets.
>          (lib.cmakeFeature "LLVM_BINUTILS_INCDIR" "${libbfd.plugin-api-header}/include")
>        ]
> +      ++ optionals (zstd != null) [
> +        (lib.cmakeFeature "LLVM_ENABLE_ZSTD" "FORCE_ON")

thank you! this is very close to what i was thinking of, but i think it can even be marginally simpler. i believe the `LLVM_USE_STATIC_ZSTD` can be entirely autodetected, so we shouldn't need to specify that at all. you should just be able to drop that, and i tested earlier that that still works and is able to use zstd fine.
