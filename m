From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 10 Nov 2017 10:55:31 +0000
Message-ID: <31150.rc150206510@nixpkgs.nixlore.dev>
In-Reply-To: <31150.patch.bf70097af228@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.patch.bf70097af228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r150206510
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6215,6 +6217,10 @@ with pkgs;
>    rust = callPackage ../development/compilers/rust { };
>    inherit (rust) cargo rustc;
>  
> +  mkRustCrate = callPackage ../build-support/rust/rust-utils.nix { };

I usually try to avoid those discussion about naming things. Would like to stay with the name `mkRustCrate` to differentiate from `buildRustPackage`? Or would it not be better to name it `buildRustCrate` and become consistent with the other `builders`: `buildGoPackage`, `buildRubyGem`, `buildPythonPackage`, `buildPerlPackage`, `buildNodePackage`? (not that we are very consistent in nixpkgs as we could be).
