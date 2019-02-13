From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkit: init at v0.4.0
Date: Wed, 13 Feb 2019 11:12:27 +0000
Message-ID: <52441.rc256349491@nixpkgs.nixlore.dev>
In-Reply-To: <52441.rc256321468@nixpkgs.nixlore.dev>
References: <52441@nixpkgs.nixlore.dev> <52441.rc256321468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52441#discussion_r256349491
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/buildkit/default.nix b/pkgs/development/tools/buildkit/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, lib, fetchFromGitHub, buildGoPackage }:
> +
> +buildGoPackage rec {
> +  name = "buildkit${version}";

We can use `pname` in `buildGoPackage` now
```suggestion
  pname = "buildkit";
```
