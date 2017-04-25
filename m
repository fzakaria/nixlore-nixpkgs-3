From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix cross compilation of LLVM-3.9
Date: Tue, 25 Apr 2017 20:03:10 +0000
Message-ID: <25218.rc113295832@nixpkgs.nixlore.dev>
In-Reply-To: <25218.patch.ad778a64d7c8@nixpkgs.nixlore.dev>
References: <25218@nixpkgs.nixlore.dev> <25218.patch.ad778a64d7c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25218#discussion_r113295832
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/3.9/llvm.nix b/pkgs/development/compilers/llvm/3.9/llvm.nix
> @@ -39,7 +42,13 @@ in stdenv.mkDerivation rec {
>  
>    outputs = [ "out" ] ++ stdenv.lib.optional enableSharedLibraries "lib";
>  
> -  buildInputs = [ perl groff cmake libxml2 python libffi ]
> +  buildInputs = [
> +    buildPackages.perl

Can these be `nativeBuildInputs`? might not even cause rebuild for native due to some normalizing in stdenv.
