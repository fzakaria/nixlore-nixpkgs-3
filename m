From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: bootstrap cmake and python on darwin
Date: Mon, 02 Jan 2017 21:51:08 +0000
Message-ID: <21596.rc94347386@nixpkgs.nixlore.dev>
In-Reply-To: <21596.patch.538d1b688afb@nixpkgs.nixlore.dev>
References: <21596@nixpkgs.nixlore.dev> <21596.patch.538d1b688afb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21596#discussion_r94347386
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5176,9 +5176,13 @@ in
>      inherit (stdenvAdapters) overrideCC;
>    };
>  
> -  llvmPackages_37 = callPackage ../development/compilers/llvm/3.7 {
> +  llvmPackages_37 = callPackage ../development/compilers/llvm/3.7 ({

I'm pretty sure I should do this somewhere else but I couldn't get it working in the stdenv bootstrap phases.
