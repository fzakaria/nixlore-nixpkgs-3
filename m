From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goBuildPackage: Add -x to the go build command if NIX_DEBUG >= 1
Date: Tue, 17 Jul 2018 18:22:29 +0000
Message-ID: <43664.rc203130222@nixpkgs.nixlore.dev>
In-Reply-To: <43664.rc203129132@nixpkgs.nixlore.dev>
References: <43664@nixpkgs.nixlore.dev> <43664.rc203129132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43664#discussion_r203130222
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -151,6 +151,11 @@ go.stdenv.mkDerivation (
>        fi
>      }
>  
> +    export GO_X=""
> +    if (( "''${NIX_DEBUG:-0}" >= 1 )); then
> +      export GO_X="-x"

Use `buildFlagsArray+=(-x)` instead of the variable.
