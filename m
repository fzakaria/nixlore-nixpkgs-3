From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] rust uplift for 17.03
Date: Sat, 01 Jul 2017 00:21:52 +0000
Message-ID: <26970.rc125149514@nixpkgs.nixlore.dev>
In-Reply-To: <26970.patch.db7c1762bd55@nixpkgs.nixlore.dev>
References: <26970@nixpkgs.nixlore.dev> <26970.patch.db7c1762bd55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26970#discussion_r125149514
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -98,15 +80,26 @@ stdenv.mkDerivation {
>      # https://reviews.llvm.org/rL281650
>      rm -vr src/test/run-pass/issue-36474.rs || true
>  
> +    # Disable some failing gdb tests. Try re-enabling these when gdb
> +    # is updated past version 7.12.
> +    rm src/test/debuginfo/basic-types-globals.rs

Call `rm` once instead.
