From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 10 Nov 2017 12:55:07 +0000
Message-ID: <31150.rc150227716@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc150206510@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc150206510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r150227716
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6215,6 +6217,10 @@ with pkgs;
>    rust = callPackage ../development/compilers/rust { };
>    inherit (rust) cargo rustc;
>  
> +  mkRustCrate = callPackage ../build-support/rust/rust-utils.nix { };

yes indeed it does, I use your solution on my projects too. Though it's customized. I'll probably be removing that code in favour of this code. I renamed it to `build-rust-package` or to that effect and added an attribute `type = "crate"`. I have a few other build types already. (see https://github.com/fractalide/fractalide/blob/master/modules/rs/crates/default.nix#L62-L72 for more details)
