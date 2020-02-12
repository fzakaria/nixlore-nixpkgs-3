From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo: use bundled libgit2
Date: Wed, 12 Feb 2020 16:11:32 +0000
Message-ID: <79930.rc378353624@nixpkgs.nixlore.dev>
In-Reply-To: <79930.patch.e1ed62abc2b5@nixpkgs.nixlore.dev>
References: <79930@nixpkgs.nixlore.dev> <79930.patch.e1ed62abc2b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79930#discussion_r378353624
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
> @@ -21,7 +21,9 @@ rustPlatform.buildRustPackage {
>    buildInputs = [ cacert file curl python3 openssl zlib libgit2 ]
>      ++ stdenv.lib.optionals stdenv.isDarwin [ CoreFoundation Security libiconv ];
>  
> -  LIBGIT2_SYS_USE_PKG_CONFIG = 1;
> +  # cargo uses git-rs which is made for a version of libgit2 from recent master that
> +  # is not compatible with the current version in nixpkgs.
> +  #LIBGIT2_SYS_USE_PKG_CONFIG = 1;

You can remove `libgit2` from buildInputs in that case.
