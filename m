From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: don't execute check-meta.nix 15,000 times
Date: Thu, 11 Apr 2019 17:44:40 +0000
Message-ID: <59323.rc274549727@nixpkgs.nixlore.dev>
In-Reply-To: <59323.patch.817c933878d1@nixpkgs.nixlore.dev>
References: <59323@nixpkgs.nixlore.dev> <59323.patch.817c933878d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59323#discussion_r274549727
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -1,5 +1,13 @@
>  { lib, config, stdenv }:
>  
> +let
> +  check-meta = import ./check-meta.nix {
> +        inherit lib config;

Make sure to use the 2 space indentation.
