From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: fix cross-compilation
Date: Thu, 29 Nov 2018 18:49:20 +0000
Message-ID: <51226.rc237613161@nixpkgs.nixlore.dev>
In-Reply-To: <51226.rc237610326@nixpkgs.nixlore.dev>
References: <51226@nixpkgs.nixlore.dev> <51226.rc237610326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51226#discussion_r237613161
X-GitHub-Login: Ericson2314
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

If it does then yes we can remove any mention of target and share llvms. Just compiler-rt would be rebuilt.
