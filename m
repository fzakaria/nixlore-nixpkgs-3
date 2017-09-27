From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: init 5.0
Date: Wed, 27 Sep 2017 20:22:19 +0000
Message-ID: <29541.rc141457163@nixpkgs.nixlore.dev>
In-Reply-To: <29541.patch.fb7ebf3c93f3@nixpkgs.nixlore.dev>
References: <29541@nixpkgs.nixlore.dev> <29541.patch.fb7ebf3c93f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29541#discussion_r141457163
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/5/clang/default.nix b/pkgs/development/compilers/llvm/5/clang/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +      "-DCLANG_INCLUDE_DOCS=ON"
> +      "-DLLVM_ENABLE_SPHINX=ON"
> +      "-DSPHINX_OUTPUT_MAN=ON"
> +      "-DSPHINX_OUTPUT_HTML=OFF"
> +      "-DSPHINX_WARNINGS_AS_ERRORS=OFF"
> +    ]
> +    # Maybe with compiler-rt this won't be needed?
> +    ++ stdenv.lib.optional stdenv.isLinux "-DGCC_INSTALL_PREFIX=${gcc}"

using `stdenv.cc.isGNU` might be a little more correct here.
