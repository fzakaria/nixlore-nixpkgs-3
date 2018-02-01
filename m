From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] llvm 6: init
Date: Thu, 01 Feb 2018 18:11:09 +0000
Message-ID: <34457.rc165441284@nixpkgs.nixlore.dev>
In-Reply-To: <34457.patch.b36ea92f88db@nixpkgs.nixlore.dev>
References: <34457@nixpkgs.nixlore.dev> <34457.patch.b36ea92f88db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34457#discussion_r165441284
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/6/llvm.nix b/pkgs/development/compilers/llvm/6/llvm.nix
> @@ -0,0 +1,171 @@
> [...]
> +
> +  # Used when creating a version-suffixed symlink of libLLVM.dylib
> +  shortVersion = with stdenv.lib;
> +    concatStringsSep "." (take 2 (splitString "." release_version));
> +in stdenv.mkDerivation (rec {
> +  name = "llvm-${version}";
> +
> +  unpackPhase = ''

I cleaned this up on a test branch recently, let me see if I can find it.
