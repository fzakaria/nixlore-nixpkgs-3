From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multicompiler: add multicompiler package
Date: Thu, 01 Mar 2018 14:35:40 +0000
Message-ID: <30632.rc171576787@nixpkgs.nixlore.dev>
In-Reply-To: <30632.patch.e79de6709af9@nixpkgs.nixlore.dev>
References: <30632@nixpkgs.nixlore.dev> <30632.patch.e79de6709af9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30632#discussion_r171576787
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/multicompiler/default.nix b/pkgs/development/compilers/multicompiler/default.nix
> @@ -0,0 +1,140 @@
> [...]
> +      ln -s $out/lib/clang/3.5.2/include $incdir
> +      set +x
> +      '';
> +
> +    # Clang expects to find LLVMgold in its own prefix
> +    # Clang expects to find sanitizer libraries in its own prefix
> +    postInstall = ''
> +      #ln -sv ${pkgs.llvm}/lib/LLVMgold.so $out/lib

What's this about?
