From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parity: 2.5.11 -> 2.7.2
Date: Tue, 18 Feb 2020 06:00:11 +0000
Message-ID: <80160.rc380467733@nixpkgs.nixlore.dev>
In-Reply-To: <80160.patch.991276361b77@nixpkgs.nixlore.dev>
References: <80160@nixpkgs.nixlore.dev> <80160.patch.991276361b77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80160#discussion_r380467733
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/parity/default.nix b/pkgs/applications/blockchains/parity/default.nix
> @@ -1,6 +1,46 @@
> [...]
> -  import ./parity.nix { inherit version sha256 cargoSha256; }
> +{ lib
> +, fetchFromGitHub
> +, rustPlatform
> +, cmake
> +, llvmPackages
> +, openssl
> +, pkgconfig

preference on using the canonical name, and not the alias
```suggestion
, pkg-config
```
