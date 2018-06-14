From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin bootstrapping: Avoid overriding aliases for LLVM
Date: Thu, 14 Jun 2018 21:15:11 +0000
Message-ID: <42034.rc195573514@nixpkgs.nixlore.dev>
In-Reply-To: <42034.rc195540722@nixpkgs.nixlore.dev>
References: <42034@nixpkgs.nixlore.dev> <42034.rc195540722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42034#discussion_r195573514
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -272,13 +276,18 @@ in rec {
> [...]
> +        tools = super.llvmPackages_5.tools.extend (_: _: {
> +          llvm = llvmPackages_5.llvm.override { inherit libcxxabi; };
> +          clang-unwrapped = llvmPackages_5.clang-unwrapped.override { llvm = self.llvmPackages_5.llvm; };
> +        });
> +        libraries = super.llvmPackages_5.libraries.extend (_: _: {
> +          inherit (llvmPackages_5) libcxx libcxxabi;
> +        });
> +      in { inherit tools libraries; } // tools // libraries);

Yeah, or just deprecate the versioned aliases and only expose attributes for the current version.
