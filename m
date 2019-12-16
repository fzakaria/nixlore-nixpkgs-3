From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Various fetchcargo improvements
Date: Mon, 16 Dec 2019 00:32:16 +0000
Message-ID: <74863.rc358019370@nixpkgs.nixlore.dev>
In-Reply-To: <74863.rc358012634@nixpkgs.nixlore.dev>
References: <74863@nixpkgs.nixlore.dev> <74863.rc358012634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74863#discussion_r358019370
X-GitHub-Login: alyssais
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

Not sure I understand? It’s used here:

https://github.com/NixOS/nixpkgs/blob/83ac9c07e4df352e177ebdf978320089a137183a/pkgs/build-support/rust/default.nix#L31
