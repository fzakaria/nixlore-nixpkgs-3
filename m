From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] [WIP] mingw-w64 for haskell cross compilation with ghc.
Date: Sat, 17 Mar 2018 15:44:13 +0000
Message-ID: <37254.rc175261570@nixpkgs.nixlore.dev>
In-Reply-To: <37254.patch.68d2d15f0017@nixpkgs.nixlore.dev>
References: <37254@nixpkgs.nixlore.dev> <37254.patch.68d2d15f0017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37254#discussion_r175261570
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.2.1-binary.nix b/pkgs/development/compilers/ghc/8.2.1-binary.nix
> @@ -4,7 +4,7 @@
>  }:
>  
>  # Prebuilt only does native
> -assert stdenv.targetPlatform == stdenv.hostPlatform;
> +# assert stdenv.targetPlatform == stdenv.hostPlatform;

While disabling this check, allows most of the cross compilation to succeed on macOS, I believe this is also the reason why we end up with mixed (build and target) packages in the stdenv eventually.
