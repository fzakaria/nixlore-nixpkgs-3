From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mark broken master
Date: Fri, 17 Apr 2020 18:31:23 +0000
Message-ID: <85417.rc410399791@nixpkgs.nixlore.dev>
In-Reply-To: <85417.rc409981958@nixpkgs.nixlore.dev>
References: <85417@nixpkgs.nixlore.dev> <85417.rc409981958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85417#discussion_r410399791
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1501,4 +1502,28 @@ self: super: {
> [...]
> +  provenience = markBroken super.provenience;
> +  refractor = markBroken super.refractor;
> +  shwifty = markBroken super.shwifty;
> +  smallcheck-kind-generics = markBroken super.smallcheck-kind-generics;
> +  traversal-template = markBroken super.traversal-template;
> +  vector-text = markBroken super.vector-text;
> +  zbar = markBroken super.zbar;
> +

`release-20.03` has greatly diverged from `master`. We're based on a very different package set and a different compiler, too. Porting those "mark broken" overrides into `master` makes little sense. Generally speaking, we mark broken packages as such semi-automatically once per week anyway. Please don't merge those changes into master.
