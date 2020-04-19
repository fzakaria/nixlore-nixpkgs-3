From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: bootstrap from source
Date: Sun, 19 Apr 2020 10:24:44 +0000
Message-ID: <85542.rc410872026@nixpkgs.nixlore.dev>
In-Reply-To: <85542.patch.c214df698ba9@nixpkgs.nixlore.dev>
References: <85542@nixpkgs.nixlore.dev> <85542.patch.c214df698ba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542#discussion_r410872026
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mrustc/default.nix b/pkgs/development/compilers/mrustc/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  version = "0.9";
> +  rev = "15773561e40ca5c8cffe0a618c544b6cfdc5ad7e";
> +  tag = "v${version}";
> +in
> +
> +stdenv.mkDerivation {
> +  inherit version;
> +  name = "mrustc";

use `pname` instead of `name`
