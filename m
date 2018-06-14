From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin bootstrapping: Avoid overriding aliases for LLVM
Date: Thu, 14 Jun 2018 19:16:08 +0000
Message-ID: <42034.rc195540722@nixpkgs.nixlore.dev>
In-Reply-To: <42034.patch.1eacf21bd4cf@nixpkgs.nixlore.dev>
References: <42034@nixpkgs.nixlore.dev> <42034.patch.1eacf21bd4cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42034#discussion_r195540722
X-GitHub-Login: Ericson2314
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

@matthewbauer at some point lets make the `// tools // libraries` happen in `aliases.nix` so the overrides here can be simpler.
