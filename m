From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow using LLVM for cross compilation toolchain
Date: Fri, 22 Feb 2019 19:55:51 +0000
Message-ID: <55750.rc259489774@nixpkgs.nixlore.dev>
In-Reply-To: <55750.patch.b86e62d30d46@nixpkgs.nixlore.dev>
References: <55750@nixpkgs.nixlore.dev> <55750.patch.b86e62d30d46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55750#discussion_r259489774
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/7/default.nix b/pkgs/development/compilers/llvm/7/default.nix
> @@ -70,13 +70,65 @@ let
> [...]
> +      '' + mkExtraBuildCommands cc;
> +    };
> +
> +    lldClangNoCompilerRt = wrapCCWith rec {
> +      cc = tools.clang-unwrapped;
> +      bintools = wrapBintoolsWith {
> +        inherit (tools) bintools;
> +        libc = null;

should set isLLVM or similar
