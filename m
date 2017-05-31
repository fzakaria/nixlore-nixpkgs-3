From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: 1.15.0 -> 1.17.0
Date: Wed, 31 May 2017 20:45:43 +0000
Message-ID: <26275.rc119469192@nixpkgs.nixlore.dev>
In-Reply-To: <26275.patch.3d601f6a8a4b@nixpkgs.nixlore.dev>
References: <26275@nixpkgs.nixlore.dev> <26275.patch.3d601f6a8a4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26275#discussion_r119469192
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -141,7 +135,8 @@ stdenv.mkDerivation {
>      sed -i '28s/home_dir().is_some()/true/' ./src/test/run-pass/env-home-dir.rs
>    '';
>  
> -  doCheck = true;
> +  # XXX: fix test failures
> +  doCheck = false;

this needs to be addressed before merging.
