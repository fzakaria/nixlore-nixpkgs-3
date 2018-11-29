From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: fix cross-compilation
Date: Thu, 29 Nov 2018 21:37:37 +0000
Message-ID: <51226.rc237668097@nixpkgs.nixlore.dev>
In-Reply-To: <51226.rc237610326@nixpkgs.nixlore.dev>
References: <51226@nixpkgs.nixlore.dev> <51226.rc237610326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51226#discussion_r237668097
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/3.8/llvm.nix b/pkgs/development/compilers/llvm/3.8/llvm.nix
> @@ -18,6 +18,18 @@
> [...]
> +    else if platform.parsed.cpu.name == "aarch64" then
> +      "AArch64"
> +    else if platform.parsed.cpu.family == "arm" then
> +      "ARM"
> +    else if platform.parsed.cpu.family == "mips" then
> +      "Mips"
> +    else
> +      throw "Unsupported system";

I did not do that because libllvm is also used for jit compiling and therefore a dependency of some applications. Do you think building all backends would have many users? Most of the time I think one picks one host platform to compile for and this is also how our cross-buildsystem is designed. So it won't be useful for many people to have all backends.
