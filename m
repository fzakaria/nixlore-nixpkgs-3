From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 10 Nov 2017 12:29:34 +0000
Message-ID: <31150.rc150223431@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc150206510@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc150206510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r150223431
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

Ultimately, this solution should build anything `cargo build` can build. It already does, for many crates on crates.io (and my own projects).
