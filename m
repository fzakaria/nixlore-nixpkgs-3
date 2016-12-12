From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] helm (kubernetes): init at v2.0.2
Date: Mon, 12 Dec 2016 00:32:30 +0000
Message-ID: <21075.rc91870707@nixpkgs.nixlore.dev>
In-Reply-To: <21075.rc91860153@nixpkgs.nixlore.dev>
References: <21075@nixpkgs.nixlore.dev> <21075.rc91860153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21075#discussion_r91870707
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -0,0 +1,45 @@
> +{ stdenv, fetchurl, kubernetes }:
> +let
> +  arch = if stdenv.isLinux

Ok, that's something we can improve in future, i will open issue. Is helm also built as static binary? (run ldd on helm)
