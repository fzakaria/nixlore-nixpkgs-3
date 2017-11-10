From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 10 Nov 2017 10:56:35 +0000
Message-ID: <31150.rc150206725@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc150206510@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc150206510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r150206725
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6215,6 +6217,10 @@ with pkgs;
>    rust = callPackage ../development/compilers/rust { };
>    inherit (rust) cargo rustc;
>  
> +  mkRustCrate = callPackage ../build-support/rust/rust-utils.nix { };

I like `buildRustCrate` better, but don't have a strong opinion.
