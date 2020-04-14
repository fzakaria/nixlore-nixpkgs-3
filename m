From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] C++ compilers: Be sane with standard libraries
Date: Tue, 14 Apr 2020 02:34:17 +0000
Message-ID: <85189.rc407830272@nixpkgs.nixlore.dev>
In-Reply-To: <85189.patch.f3f7612a409e@nixpkgs.nixlore.dev>
References: <85189@nixpkgs.nixlore.dev> <85189.patch.f3f7612a409e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85189#discussion_r407830272
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/7/default.nix b/pkgs/development/compilers/llvm/7/default.nix
> @@ -87,48 +79,78 @@ let
>  
>      lldb = callPackage ./lldb.nix {};
>  
> +    # Below, is the LLVM bootstrapping logic. It handles building a

Hmm, why does this go in LLVM 7 and not the others?
