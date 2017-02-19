From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] LLVM 4.0 rc2
Date: Sun, 19 Feb 2017 18:43:16 +0000
Message-ID: <22970.rc101925274@nixpkgs.nixlore.dev>
In-Reply-To: <22970.rc101912566@nixpkgs.nixlore.dev>
References: <22970@nixpkgs.nixlore.dev> <22970.rc101912566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22970#discussion_r101925274
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/4.0/lldb.nix b/pkgs/development/compilers/llvm/4.0/lldb.nix
> @@ -0,0 +1,47 @@
> [...]
> +      cmake/modules/LLDBStandalone.cmake
> +    sed -i 's,".*tools/clang/include","${clang-unwrapped}/include",' \
> +      cmake/modules/LLDBStandalone.cmake
> +    sed -i 's,"$.LLVM_LIBRARY_DIR.",${llvm}/lib ${clang-unwrapped}/lib,' \
> +      cmake/modules/LLDBStandalone.cmake
> +  '';
> +
> +  buildInputs = [ cmake python which swig ncurses zlib libedit llvm ];

Whoops, my mistake.  Will be fixed in next push.
