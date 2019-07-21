From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Sun, 21 Jul 2019 09:47:17 +0000
Message-ID: <65041.rc305609616@nixpkgs.nixlore.dev>
In-Reply-To: <65041.patch.ef8736e86e20@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev> <65041.patch.ef8736e86e20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#discussion_r305609616
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -72,6 +67,12 @@ in buildPythonPackage rec {
>    PYTORCH_BUILD_VERSION = version;
>    PYTORCH_BUILD_NUMBER = 0;
>  
> +  USE_FBGEMM = 0; # this can't build because of CMAKE downloads

Worth reviewing the instructions at https://github.com/pytorch/FBGEMM. Looks like we can avoid downloads by setting ASMJIT_SRC_DIR, CPUINFO_SRC_DIR, GOOGLETEST_SOURCE_DIR.
