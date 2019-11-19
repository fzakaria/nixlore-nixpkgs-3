From: "kmcopper" <kmcopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improvements to the NixOS Hardened Profile
Date: Tue, 19 Nov 2019 16:15:03 +0000
Message-ID: <73763.rc348022366@nixpkgs.nixlore.dev>
In-Reply-To: <73763.rc348008955@nixpkgs.nixlore.dev>
References: <73763@nixpkgs.nixlore.dev> <73763.rc348008955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73763#discussion_r348022366
X-GitHub-Login: kmcopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/8/compiler-rt.nix b/pkgs/development/compilers/llvm/8/compiler-rt.nix
> @@ -7,6 +7,10 @@ stdenv.mkDerivation {
>    nativeBuildInputs = [ cmake python llvm ];
>    buildInputs = stdenv.lib.optional stdenv.hostPlatform.isDarwin libcxxabi;
>  
> +  NIX_CFLAGS_COMPILE = [
> +    "-DSCUDO_DEFAULT_OPTIONS=DeleteSizeMismatch=0:DeallocationTypeMismatch=0"

I tried there and it ends up uninitialized
