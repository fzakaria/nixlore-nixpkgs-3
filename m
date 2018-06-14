From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm 5: split out compiler-rt and remove libcxxabi dep
Date: Thu, 14 Jun 2018 22:55:58 +0000
Message-ID: <42048.rc195595173@nixpkgs.nixlore.dev>
In-Reply-To: <42048.rc195578009@nixpkgs.nixlore.dev>
References: <42048@nixpkgs.nixlore.dev> <42048.rc195578009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42048#discussion_r195595173
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/5/compiler-rt.nix b/pkgs/development/compilers/llvm/5/compiler-rt.nix
> @@ -0,0 +1,32 @@
> [...]
> +  nativeBuildInputs = [ cmake python llvm ];
> +  buildInputs = stdenv.lib.optional stdenv.hostPlatform.isDarwin libcxxabi;
> +
> +  configureFlags = [
> +    "-DCOMPILER_RT_DEFAULT_TARGET_ONLY=ON"
> +  ];
> +
> +  outputs = [ "dev" "out" ];

Oops. No reason. Good catch.
