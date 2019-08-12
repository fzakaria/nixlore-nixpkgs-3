From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozart2: init at 2.0.1
Date: Mon, 12 Aug 2019 11:18:32 +0000
Message-ID: <49272.rc312876050@nixpkgs.nixlore.dev>
In-Reply-To: <49272.patch.841f3d031bae@nixpkgs.nixlore.dev>
References: <49272@nixpkgs.nixlore.dev> <49272.patch.841f3d031bae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49272#discussion_r312876050
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mozart/default.nix b/pkgs/development/compilers/mozart/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +, emacs25-nox
> +, jre_headless
> +, tcl
> +, tk
> +}:
> +
> +llvmPackages.stdenv.mkDerivation rec {
> +  name = "mozart2-${version}";

Please consider using ``pname``.
