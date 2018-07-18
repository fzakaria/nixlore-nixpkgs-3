From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goBuildPackage: Add -x to the go build command if NIX_DEBUG >= 1
Date: Wed, 18 Jul 2018 07:54:57 +0000
Message-ID: <43664.rc203282640@nixpkgs.nixlore.dev>
In-Reply-To: <43664.rc203129132@nixpkgs.nixlore.dev>
References: <43664@nixpkgs.nixlore.dev> <43664.rc203129132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43664#discussion_r203282640
X-GitHub-Login: nlewo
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

Done
