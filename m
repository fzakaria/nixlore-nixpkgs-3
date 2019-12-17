From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Various fetchcargo improvements
Date: Tue, 17 Dec 2019 15:25:48 +0000
Message-ID: <74863.rc358855301@nixpkgs.nixlore.dev>
In-Reply-To: <74863.rc358012634@nixpkgs.nixlore.dev>
References: <74863@nixpkgs.nixlore.dev> <74863.rc358012634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74863#discussion_r358855301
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

Oh my bad, I looked at the changes, that you add `fetchcargo` argument but do not add any uses of it. Now I see that the point is to pass the local version referencing correct `cargo`.
