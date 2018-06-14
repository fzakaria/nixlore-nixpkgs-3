From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm 5: split out compiler-rt and remove libcxxabi dep
Date: Thu, 14 Jun 2018 21:22:18 +0000
Message-ID: <42048.rc195575464@nixpkgs.nixlore.dev>
In-Reply-To: <42048.patch.6e7e22da7085@nixpkgs.nixlore.dev>
References: <42048@nixpkgs.nixlore.dev> <42048.patch.6e7e22da7085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42048#discussion_r195575464
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -280,12 +282,14 @@ in rec {
> [...]
> -        tools = super.llvmPackages_5.tools.extend (_: _: {
> -          llvm = llvmPackages_5.llvm.override { inherit libcxxabi; };
> -          clang-unwrapped = llvmPackages_5.clang-unwrapped.override { llvm = self.llvmPackages_5.llvm; };
> +        tools = super.llvmPackages_5.tools.extend (llvmSelf: _: {
> +          inherit (llvmPackages_5) llvm;
> +          # The .override that was here before had the side affect of removing
> +          # the hacked-in "man" output.
> +          clang-unwrapped = builtins.removeAttrs llvmPackages_5.clang-unwrapped [ "man" ];

I think the manpages are in a separate drv now, so we can probably get rid of the extra output.
