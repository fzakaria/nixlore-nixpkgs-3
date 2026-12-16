From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Wed, 16 Dec 2026 09:50:19 +0000
Message-ID: <598757.rc4943786976@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.c0c917467a5f@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.c0c917467a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4943786976
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216095019.ch8UNXu-iIblqqpS-z6rSy7SX7gL8tSRwEAAarCQpZc@z>

> diff --git a/pkgs/development/rocm-modules/10/llvm/default.nix b/pkgs/development/rocm-modules/10/llvm/default.nix
> @@ -559,16 +455,7 @@ overrideLlvmPackagesRocm (s: {
> [...]
> -        name = "lfi-introduce-aarch64-lfi-target.patch";
> -        url = "https://github.com/llvm/llvm-project/commit/2c05ae4b8f85927d55f862fdf61bea564e2ea944.patch";
> -        relative = "compiler-rt";
> -        hash = "sha256-xgvVXG+IGa9qwv60ioER6N5nC7XPRPEDHVUrQ5n9RBI=";
> -      })
> -    ]
> -    ++ old.patches;
> +    patches = [ ] ++ old.patches;

Can just remove this line?
