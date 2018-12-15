From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide real dsymutil to darwin stdenv
Date: Sat, 15 Dec 2018 20:21:37 +0000
Message-ID: <52256.rc241959710@nixpkgs.nixlore.dev>
In-Reply-To: <52256.rc241959150@nixpkgs.nixlore.dev>
References: <52256@nixpkgs.nixlore.dev> <52256.rc241959150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52256#discussion_r241959710
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -15,6 +15,7 @@ in
>    binutils-unwrapped = callPackage ../os-specific/darwin/binutils {
>      inherit (darwin) cctools;
>      inherit (pkgs) binutils-unwrapped;
> +    inherit (pkgs.llvmPackages_5) llvm;

For bootstrapping you need it to be llvmPackages_5. Otherwise you would get infinite recursion. I guess we can just rely on llvmPackages = llvmPackages_5 though...
