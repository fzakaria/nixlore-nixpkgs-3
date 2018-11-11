From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/incron: added nixos test to ensure expected behaviour
Date: Sun, 11 Nov 2018 00:36:13 +0000
Message-ID: <50210.rc232470635@nixpkgs.nixlore.dev>
In-Reply-To: <50210.patch.24af0bc2b529@nixpkgs.nixlore.dev>
References: <50210@nixpkgs.nixlore.dev> <50210.patch.24af0bc2b529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50210#discussion_r232470635
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/incron.nix b/nixos/tests/incron.nix
> @@ -0,0 +1,52 @@
> +import ./make-test.nix ({ pkgs, lib, ... }:
> +
> +{
> +  name = "incron";
> +  meta = [ lib.maintainers.aanderse ];

This should be `meta.maintainers = lib.maintainers.aanderse;` :)
