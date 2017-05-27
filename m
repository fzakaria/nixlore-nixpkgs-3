From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldb-4: Patch to fix libedit usage on Linux
Date: Sat, 27 May 2017 09:13:24 +0000
Message-ID: <26099.rc118817241@nixpkgs.nixlore.dev>
In-Reply-To: <26099.patch.5e659e94a606@nixpkgs.nixlore.dev>
References: <26099@nixpkgs.nixlore.dev> <26099.patch.5e659e94a606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26099#discussion_r118817241
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/4/lldb.nix b/pkgs/development/compilers/llvm/4/lldb.nix
> @@ -27,6 +27,8 @@ stdenv.mkDerivation {
>        cmake/modules/LLDBStandalone.cmake
>      sed -i 's,"$.LLVM_LIBRARY_DIR.",${llvm}/lib ${clang-unwrapped}/lib,' \
>        cmake/modules/LLDBStandalone.cmake
> +
> +    patch -p1 -i ${./lldb-libedit.patch}

why didn't you use [`patches`](http://nixos.org/nixpkgs/manual/#ssec-patch-phase)?
