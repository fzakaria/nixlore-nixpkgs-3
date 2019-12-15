From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: init at 1.2.1
Date: Sun, 15 Dec 2019 23:59:39 +0000
Message-ID: <75527.rc358016976@nixpkgs.nixlore.dev>
In-Reply-To: <75527.patch.9a8454a7a9e1@nixpkgs.nixlore.dev>
References: <75527@nixpkgs.nixlore.dev> <75527.patch.9a8454a7a9e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75527#discussion_r358016976
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/hasura/cli.nix b/pkgs/servers/hasura/cli.nix
> @@ -0,0 +1,33 @@
> +{ buildGoPackage, graphql-engine }:
> +
> +buildGoPackage rec {

why not `buildGoModule`? If that is because go module isn't at root, I've just added support for custom go module root path - https://github.com/NixOS/nixpkgs/commit/debca548f928c23d4dcb8d66098ceba693f14982#diff-d6d18e3aa6d1cc223b1b69d1d394dfa3R14
