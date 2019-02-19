From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hetzner-kube: 0.3.1 -> 0.3.2rc1
Date: Tue, 19 Feb 2019 22:30:21 +0000
Message-ID: <55403.rc258258431@nixpkgs.nixlore.dev>
In-Reply-To: <55403.patch.3c3ccaed81e0@nixpkgs.nixlore.dev>
References: <55403@nixpkgs.nixlore.dev> <55403.patch.3c3ccaed81e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55403#discussion_r258258431
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hetzner-kube/default.nix b/pkgs/applications/networking/cluster/hetzner-kube/default.nix
> @@ -1,18 +1,20 @@
>  { lib, buildGoPackage, fetchFromGitHub, ... }:
>  
> -let version = "0.3.1"; in
> -
> -buildGoPackage {
> -  name = "hetzner-kube-${version}";
> +buildGoPackage rec {
> +  name = "${pname}-${version}";

This is done default now in `stdenv.mkDerivation` and extends to `buildGoPackage`
