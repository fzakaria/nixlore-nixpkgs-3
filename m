From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improvements to the NixOS Hardened Profile
Date: Tue, 19 Nov 2019 15:54:02 +0000
Message-ID: <73763.rc348008955@nixpkgs.nixlore.dev>
In-Reply-To: <73763@nixpkgs.nixlore.dev>
References: <73763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73763#discussion_r348008955
X-GitHub-Login: joachifm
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

I'd think `cmakeFlags` would be a more natural place to pass this? Or does that not work?
