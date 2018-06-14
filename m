From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm 5: split out compiler-rt and remove libcxxabi dep
Date: Thu, 14 Jun 2018 21:14:14 +0000
Message-ID: <42048.rc195573298@nixpkgs.nixlore.dev>
In-Reply-To: <42048.patch.6e7e22da7085@nixpkgs.nixlore.dev>
References: <42048@nixpkgs.nixlore.dev> <42048.patch.6e7e22da7085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42048#discussion_r195573298
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/5/compiler-rt.nix b/pkgs/development/compilers/llvm/5/compiler-rt.nix
> @@ -0,0 +1,32 @@
> [...]
> +  inherit version;
> +  src =  fetch "compiler-rt" "0ipd4jdxpczgr2w6lzrabymz6dhzj69ywmyybjjc1q397zgrvziy";
> +
> +  nativeBuildInputs = [ cmake python llvm ];
> +  buildInputs = stdenv.lib.optional stdenv.hostPlatform.isDarwin libcxxabi;
> +
> +  configureFlags = [
> +    "-DCOMPILER_RT_DEFAULT_TARGET_ONLY=ON"

Why default target only, just curious?
