From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Various fetchcargo improvements
Date: Sun, 15 Dec 2019 22:51:50 +0000
Message-ID: <74863.rc358012634@nixpkgs.nixlore.dev>
In-Reply-To: <74863.patch.f22ecfcccc75@nixpkgs.nixlore.dev>
References: <74863@nixpkgs.nixlore.dev> <74863.patch.f22ecfcccc75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74863#discussion_r358012634
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
> @@ -19,17 +19,17 @@
> [...]
> +      inherit cargo;
> +    };
>  
> -      fetchcargo = buildPackages.callPackage ../../../build-support/rust/fetchcargo.nix {
> -        inherit cargo;
> -      };
> +    buildRustPackage = callPackage ../../../build-support/rust {
> +      inherit rustc cargo fetchcargo;

How this passed `fetchcargo` get used?
