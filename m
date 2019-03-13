From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use llvmPackages_7 explicitly for ccls
Date: Wed, 13 Mar 2019 11:26:50 +0000
Message-ID: <57565.rc265081818@nixpkgs.nixlore.dev>
In-Reply-To: <57565.patch.4c53321e9636@nixpkgs.nixlore.dev>
References: <57565@nixpkgs.nixlore.dev> <57565.patch.4c53321e9636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57565#discussion_r265081818
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8589,8 +8589,8 @@ in
>    };
>  
>    ccls = callPackage ../development/tools/misc/ccls {
> -    llvmPackages = llvmPackages_latest;
> -    stdenv = llvmPackages_latest.stdenv;

This should be llvm_8 right now, so this is a downgrade to llvm_7.
