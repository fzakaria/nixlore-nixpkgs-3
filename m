From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide real dsymutil to darwin stdenv
Date: Sat, 15 Dec 2018 19:57:32 +0000
Message-ID: <52256.rc241959150@nixpkgs.nixlore.dev>
In-Reply-To: <52256.patch.0a996c8ef31e@nixpkgs.nixlore.dev>
References: <52256@nixpkgs.nixlore.dev> <52256.patch.0a996c8ef31e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52256#discussion_r241959150
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -15,6 +15,7 @@ in
>    binutils-unwrapped = callPackage ../os-specific/darwin/binutils {
>      inherit (darwin) cctools;
>      inherit (pkgs) binutils-unwrapped;
> +    inherit (pkgs.llvmPackages_5) llvm;

I'm not sure using an explicit version here is a good idea, it's one more thing to keep in sync when updating the default version.
