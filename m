From: "rlupton20" <rlupton20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] helm (kubernetes): init at v2.0.2
Date: Mon, 12 Dec 2016 20:37:30 +0000
Message-ID: <21075.rc92034481@nixpkgs.nixlore.dev>
In-Reply-To: <21075.rc91860153@nixpkgs.nixlore.dev>
References: <21075@nixpkgs.nixlore.dev> <21075.rc91860153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21075#discussion_r92034481
X-GitHub-Login: rlupton20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -0,0 +1,45 @@
> +{ stdenv, fetchurl, kubernetes }:
> +let
> +  arch = if stdenv.isLinux

helm is built as a static binary:
```
$ ldd helm
	not a dynamic executable

```

Feel free to assign the issue to me. Will be good for my nix-education :).
