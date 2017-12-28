From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] added 'An Anarchist FAQ' (AFAQ) package.
Date: Thu, 28 Dec 2017 18:27:45 +0000
Message-ID: <33141.rc158981725@nixpkgs.nixlore.dev>
In-Reply-To: <33141.patch.7bb6261129c6@nixpkgs.nixlore.dev>
References: <33141@nixpkgs.nixlore.dev> <33141.patch.7bb6261129c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33141#discussion_r158981725
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/anarchism/default.nix b/pkgs/misc/anarchism/default.nix
> @@ -0,0 +1,42 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "anarchism-${version}";
> +  version = "15.0";
> +  src = fetchurl {
> +    url = https://0xacab.org/ju/afaq/repository/master/archive.tar.gz;

This will break very soon. You should provide a link to a stable archive, i.e. one that will never change. Or use `fetchgit`.
