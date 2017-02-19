From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] LLVM 4.0 rc2
Date: Sun, 19 Feb 2017 09:25:56 +0000
Message-ID: <22970.rc101912566@nixpkgs.nixlore.dev>
In-Reply-To: <22970.patch.7ea342708afd@nixpkgs.nixlore.dev>
References: <22970@nixpkgs.nixlore.dev> <22970.patch.7ea342708afd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22970#discussion_r101912566
X-GitHub-Login: LnL7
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

`libxml2` is missing for darwin https://gist.github.com/LnL7/af9d49197e2f26679ce76de2db20151b
