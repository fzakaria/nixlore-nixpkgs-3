From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Expose custom Rust registry versions
Date: Thu, 15 Jun 2017 21:18:04 +0000
Message-ID: <26582.rc122315405@nixpkgs.nixlore.dev>
In-Reply-To: <26582.patch.b42b6fd2b4fb@nixpkgs.nixlore.dev>
References: <26582@nixpkgs.nixlore.dev> <26582.patch.b42b6fd2b4fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26582#discussion_r122315405
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -8,9 +8,14 @@
> [...]
>  , cargoBuildFlags ? []
> +, registry ? null
>  , ... } @ args:
>  
>  let
> +  lib = stdenv.lib;
> +  rustRegistry = callPackage (path + /pkgs/top-level/rust-packages.nix)
> +    (lib.optionalAttrs (registry != null) { src = registry; });

this looks also a bit weird. I now made rustRegistry a proper package.
