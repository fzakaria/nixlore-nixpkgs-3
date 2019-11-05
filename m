From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipfs-cluster 0.9.0 -> 0.11.0
Date: Tue, 05 Nov 2019 15:54:57 +0000
Message-ID: <72820.rc342641692@nixpkgs.nixlore.dev>
In-Reply-To: <72820.patch.87cd9aceee9a@nixpkgs.nixlore.dev>
References: <72820@nixpkgs.nixlore.dev> <72820.patch.87cd9aceee9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72820#discussion_r342641692
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ipfs-cluster/default.nix b/pkgs/applications/networking/ipfs-cluster/default.nix
> @@ -1,35 +1,19 @@
> -{ stdenv, buildGoPackage, fetchFromGitHub, fetchgx, gx-go }:
> +{ stdenv, buildGoModule, fetchFromGitHub, fetchgx, gx-go }:
>  
> -buildGoPackage rec {
> -  pname = "ipfs-cluster";
> -  version = "0.9.0";
> +buildGoModule rec {
> +  name = "ipfs-cluster";

```suggestion
  pname = "ipfs-cluster";
```
Otherwise the version is missing from the store path.
