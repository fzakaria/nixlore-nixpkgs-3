From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcxxabi: use cmake as native build input
Date: Wed, 13 Jun 2018 00:35:04 +0000
Message-ID: <41900.rc194927581@nixpkgs.nixlore.dev>
In-Reply-To: <41900.patch.1cb1b9193b64@nixpkgs.nixlore.dev>
References: <41900@nixpkgs.nixlore.dev> <41900.patch.1cb1b9193b64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41900#discussion_r194927581
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/3.9/libc++abi.nix b/pkgs/development/compilers/llvm/3.9/libc++abi.nix
> @@ -5,7 +5,7 @@ stdenv.mkDerivation {
>  
>    src = fetch "libcxxabi" "1qi9q06zanqm8awzq83810avmvi52air6gr9zfip8mbg5viqn3cj";
>  
> -  buildInputs = [ cmake ] ++ stdenv.lib.optional (!stdenv.isDarwin && !stdenv.isFreeBSD) libunwind;
> +  nativeBuildInputs = [ cmake ] ++ stdenv.lib.optional (!stdenv.isDarwin && !stdenv.isFreeBSD) libunwind;

Please leave `libunwind` in the `buildInputs`.
