From: "progval" <progval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: bootstrap from source
Date: Sun, 19 Apr 2020 10:46:15 +0000
Message-ID: <85542.rc410875816@nixpkgs.nixlore.dev>
In-Reply-To: <85542.rc410873808@nixpkgs.nixlore.dev>
References: <85542@nixpkgs.nixlore.dev> <85542.rc410873808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542#discussion_r410875816
X-GitHub-Login: progval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/1_30.nix b/pkgs/development/compilers/rust/1_30.nix
> @@ -0,0 +1,33 @@
> [...]
> +, pkgsBuildTarget, pkgsBuildBuild
> +} @ args:
> +
> +import ./default.nix {
> +  rustcVersion = "1.30.1";
> +  rustcSha256 = "0aavdc1lqv0cjzbqwl5n59yd0bqdlhn0zas61ljf38yrvc18k8rn";
> +
> +  llvm = llvm_7;

Oops I lost some changes when moving code around. all Rust versions <1.34 need LLVM 7.
