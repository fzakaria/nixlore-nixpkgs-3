From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.{bintools{,-unwrapped,NoLibc},tblgen}: Fix metadata
Date: Tue, 22 Dec 2026 00:28:11 +0000
Message-ID: <605112.rc5009917572@nixpkgs.nixlore.dev>
In-Reply-To: <605112.rc5005540480@nixpkgs.nixlore.dev>
References: <605112@nixpkgs.nixlore.dev> <605112.rc5005540480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605112#discussion_r5009917572
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/tblgen.nix b/pkgs/development/compilers/llvm/common/tblgen.nix
> @@ -123,6 +123,8 @@ let
>        mkdir -p $out/bin
>        cp "''${targets[@]/#/bin/}" $out/bin
>      '';
> +
> +    meta = llvm_meta;

the description you wrote makes sense to me :3 you could word wrap it [like this](https://github.com/NixOS/nixpkgs/blob/3de88a443f4da475edc6cc4ef6ffe79dde803399/pkgs/development/compilers/llvm/common/libunwind/default.nix#L91-L96) to make the line a little nicer to read, but that's a purely stylistic nit at that point.
