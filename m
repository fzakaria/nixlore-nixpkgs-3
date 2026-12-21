From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.{bintools{,-unwrapped,NoLibc},tblgen}: Fix metadata
Date: Mon, 21 Dec 2026 17:51:07 +0000
Message-ID: <605112.rc5005540480@nixpkgs.nixlore.dev>
In-Reply-To: <605112.patch.c219bdaf6aa5@nixpkgs.nixlore.dev>
References: <605112@nixpkgs.nixlore.dev> <605112.patch.c219bdaf6aa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605112#discussion_r5005540480
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221175107.oZZaNUiWEj0_E-Y-i9U6sovcrwEzgDJ3oY93PlGbFPM@z>

> diff --git a/pkgs/development/compilers/llvm/common/tblgen.nix b/pkgs/development/compilers/llvm/common/tblgen.nix
> @@ -123,6 +123,8 @@ let
>        mkdir -p $out/bin
>        cp "''${targets[@]/#/bin/}" $out/bin
>      '';
> +
> +    meta = llvm_meta;

```suggestion
    meta = llvm_meta // {
      description = "Target description to C++ code generator for LLVM";
      homepage = "https://llvm.org/docs/TableGen/";
    };
```
or something to this effect, perhaps? and if you can find a good paragraph from upstream docs for `longDescription`, maybe that too?
