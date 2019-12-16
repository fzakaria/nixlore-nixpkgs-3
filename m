From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-slim: init at 1.26.1
Date: Mon, 16 Dec 2019 16:32:31 +0000
Message-ID: <75564.rc358334832@nixpkgs.nixlore.dev>
In-Reply-To: <75564.rc357434023@nixpkgs.nixlore.dev>
References: <75564@nixpkgs.nixlore.dev> <75564.rc357434023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75564#discussion_r358334832
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/docker-slim/default.nix b/pkgs/tools/misc/docker-slim/default.nix
> @@ -0,0 +1,29 @@
> +{ buildGoModule, fetchFromGitHub, stdenv, docker }:
> +
> +buildGoModule rec {

sorry for the delay
>Can you please tell me how to recognize that myself so I can be better in the future?

The main difference between both, is that `buildGoModule` abuses fixed-output derivations which may not be preferable; because introduces impurities, such as network access https://github.com/NixOS/nix/issues/2270

As @Ma27 mentioned, we should `buildGoPackage` when a package vendorizes its dependencies (`vendor/` directory), since it's a regular expression and we don’t have to maintain a `deps.nix`
In the rest of the cases, the maintainer can choose which function to use
