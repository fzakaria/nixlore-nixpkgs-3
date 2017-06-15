From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Bugzilla
Date: Thu, 15 Jun 2017 23:55:33 +0000
Message-ID: <26546.rc122338856@nixpkgs.nixlore.dev>
In-Reply-To: <26546.patch.26bf3e70698e@nixpkgs.nixlore.dev>
References: <26546@nixpkgs.nixlore.dev> <26546.patch.26bf3e70698e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26546#discussion_r122338856
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bugzilla/default.nix b/pkgs/servers/bugzilla/default.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, pkgs, fetchurl, perlPackages }:
> +
> +stdenv.mkDerivation rec {
> +
> +    name = "bugzilla-5.1.1";
> +
> +    src = fetchurl {
> +        url = "https://ftp.mozilla.org/pub/webtools/${name}.tar.gz";

maybe it would be better to fetch from github directly https://github.com/bugzilla/bugzilla
