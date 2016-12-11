From: "rlupton20" <rlupton20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] helm (kubernetes): init at v2.0.2
Date: Sun, 11 Dec 2016 18:46:53 +0000
Message-ID: <21075.rc91862095@nixpkgs.nixlore.dev>
In-Reply-To: <21075.rc91860153@nixpkgs.nixlore.dev>
References: <21075@nixpkgs.nixlore.dev> <21075.rc91860153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21075#discussion_r91862095
X-GitHub-Login: rlupton20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -0,0 +1,45 @@
> +{ stdenv, fetchurl, kubernetes }:
> +let
> +  arch = if stdenv.isLinux

To be honest it seems a bit of a pain (and I need to figure out what's going on a little better). I modeled this on `minikube` which seemed similar, so hopefully it's ok for now "as is".

I would be keen to make the package available as it is, but will happily work on improving it to build from source instead.
