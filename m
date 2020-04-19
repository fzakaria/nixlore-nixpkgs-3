From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: bootstrap from source
Date: Sun, 19 Apr 2020 10:33:54 +0000
Message-ID: <85542.rc410873633@nixpkgs.nixlore.dev>
In-Reply-To: <85542.patch.c27a821584b0@nixpkgs.nixlore.dev>
References: <85542@nixpkgs.nixlore.dev> <85542.patch.c27a821584b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542#discussion_r410873633
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/1_29.nix b/pkgs/development/compilers/rust/1_29.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rustc = buildPackages.mrustc-full;
> +    cargo = buildPackages.mrustc-full;
> +  };
> +
> +  selectRustPackage = pkgs: pkgs.rust_1_29;
> +
> +  rustcPatches = [
> +    #./0002-serde.patch

This line should probably go away
