From: "rlupton20" <rlupton20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 2.1.3 -> 2.2.3
Date: Wed, 22 Mar 2017 22:02:40 +0000
Message-ID: <24220.rc107544681@nixpkgs.nixlore.dev>
In-Reply-To: <24220.rc107540754@nixpkgs.nixlore.dev>
References: <24220@nixpkgs.nixlore.dev> <24220.rc107540754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24220#discussion_r107544681
X-GitHub-Login: rlupton20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -4,12 +4,12 @@ let
> [...]
>    checksum = if stdenv.isLinux
> -             then "8bb6f9d336ca7913556e463c5b65eb8d69778c518df2fab0d20be943fbf0efc1"
> -             else "94c9f2d511aec3d4b7dcc5f0ce6f846506169b4eb7235e1dc137d08edf408098";
> +             then "fa434644d1afd92637369a033fd65b717d8dfa910127d335e8a82c8fad74cc35"
> +             else "64420d467e03ceb666a4f22b89e08b93c06f76f5917fe539860b04cd5e5e515f";
>  in
>  stdenv.mkDerivation rec {
>    pname = "helm";

Reasonable, but I think I prefer the separation of package name and version (and hence sum of the two). Will change if that's really objectionable.
