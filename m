From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: fix cross-compilation
Date: Thu, 29 Nov 2018 18:58:21 +0000
Message-ID: <51226.rc237616506@nixpkgs.nixlore.dev>
In-Reply-To: <51226.rc237610326@nixpkgs.nixlore.dev>
References: <51226@nixpkgs.nixlore.dev> <51226.rc237610326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51226#discussion_r237616506
X-GitHub-Login: matthewbauer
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

Should we be concerned about output size/build times with this? LLVM_TARGETS_TO_BUILD is probably being overriden from the default right now when TARGET_TRIPLE is set. I kind of like that GCC's target-specific stuff doesn't give you anything for free (you have to set depsBuildBuild, nativeBuildInputs where appropriate). We might also still need DEFAULT_TARGET_TRIPLE.
