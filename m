From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcxx: fix build on linux musl
Date: Wed, 02 Oct 2019 16:07:32 +0000
Message-ID: <70244.rc330638943@nixpkgs.nixlore.dev>
In-Reply-To: <70244@nixpkgs.nixlore.dev>
References: <70244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70244#discussion_r330638943
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libunwind/default.nix b/pkgs/development/libraries/libunwind/default.nix
> @@ -9,6 +9,11 @@ stdenv.mkDerivation rec {
>      sha256 = "1y0l08k6ak1mqbfj6accf9s5686kljwgsl4vcqpxzk5n74wpm6a3";
>    };
>  
> +  # There's no "gcc_s" (shared gcc lib) on musl.

According to this, libunwind is broken on musl:

https://github.com/libunwind/libunwind#libc-requirements

We should probably switch to using LLVM's libunwind. I've added it for llvm/8/, but it may make sense to add it here as well:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/llvm/8/libunwind.nix
