From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksonnet: init at v0.11.0
Date: Wed, 27 Jun 2018 14:08:39 +0000
Message-ID: <42596.rc198508884@nixpkgs.nixlore.dev>
In-Reply-To: <42596.patch.cfdfec626630@nixpkgs.nixlore.dev>
References: <42596@nixpkgs.nixlore.dev> <42596.patch.cfdfec626630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42596#discussion_r198508884
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ksonnet/default.nix b/pkgs/applications/networking/cluster/ksonnet/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildGoPackage, fetchFromGitHub, ... }:
> +
> +let version = "0.11.0"; in

We generally put the version attribute inside of the derivation and use a recursive attribute set (`rec` keyword).
