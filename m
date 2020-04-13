From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zig: upgrade to 0.6.0
Date: Mon, 13 Apr 2020 22:49:37 +0000
Message-ID: <85183.rc407764215@nixpkgs.nixlore.dev>
In-Reply-To: <85183.patch.24b3158efca8@nixpkgs.nixlore.dev>
References: <85183@nixpkgs.nixlore.dev> <85183.patch.24b3158efca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85183#discussion_r407764215
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/default.nix b/pkgs/development/compilers/zig/default.nix
> @@ -1,25 +1,47 @@
> [...]
> +  ];
> +
> +  patches = [ ./llvm10_polly.patch ];
> +
> +  postPatch = ''
> +    export llvm_extras=-Wl,${llvmPackages.llvm}/lib/LLVMPolly.so
> +    substituteAllInPlace CMakeLists.txt
> +  '';

I think something like this should work (will also need to add `substituteAll` to the args):

```nix
  patches = [
    (substituteAll {
        src = ./llvm10_polly.patch;
        llvm_extras = "-Wl,${llvmPackages.llvm}/lib/LLVMPolly.so";
    })
  ];
```
