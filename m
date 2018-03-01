From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multicompiler: add multicompiler package
Date: Thu, 01 Mar 2018 14:33:19 +0000
Message-ID: <30632.rc171575845@nixpkgs.nixlore.dev>
In-Reply-To: <30632.patch.e79de6709af9@nixpkgs.nixlore.dev>
References: <30632@nixpkgs.nixlore.dev> <30632.patch.e79de6709af9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30632#discussion_r171575845
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/multicompiler/default.nix b/pkgs/development/compilers/multicompiler/default.nix
> @@ -0,0 +1,140 @@
> [...]
> +      cd multicompiler/tools
> +      unpackFile ${fetch mc_clang_data}
> +      mv ${mc_clang_data.name}-${mc_clang_data.ver}-src clang
> +      chmod -R ug+rw clang
> +      cd ..
> +      '';
> +
> +    buildInputs = with pkgs; [ cmake libedit libxml2 llvm python perl groff libffi ];

cmake, python, perl, and groff should be "nativeBuildInputs".
