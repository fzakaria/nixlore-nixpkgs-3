From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sphinxsearch: Add support for MySQL & xmlpipe2
Date: Thu, 27 Feb 2020 13:55:03 +0000
Message-ID: <80727.rc385139701@nixpkgs.nixlore.dev>
In-Reply-To: <80727.patch.6a6bf70e4868@nixpkgs.nixlore.dev>
References: <80727@nixpkgs.nixlore.dev> <80727.patch.6a6bf70e4868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80727#discussion_r385139701
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/sphinxsearch/default.nix b/pkgs/servers/search/sphinxsearch/default.nix
> @@ -1,31 +1,44 @@
> -{ stdenv, fetchurl, pkgconfig,
> -  version ? "2.2.11",
> -  mainSrc ? fetchurl {
> -    url = "http://sphinxsearch.com/files/sphinx-${version}-release.tar.gz";
> -    sha256 = "1aa1mh32y019j8s3sjzn4vwi0xn83dwgl685jnbgh51k16gh6qk6";
> -  }
> +{ stdenv, fetchurl, pkgconfig, expat, libmysqlclient,

Should be used `pkg-config`
