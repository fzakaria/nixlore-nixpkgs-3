From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] init: Pebble sdk at 4.5
Date: Sun, 18 Feb 2018 09:08:15 +0000
Message-ID: <35083.rc168944346@nixpkgs.nixlore.dev>
In-Reply-To: <35083.patch.c553106020a6@nixpkgs.nixlore.dev>
References: <35083@nixpkgs.nixlore.dev> <35083.patch.c553106020a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35083#discussion_r168944346
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/pebblesdk/pebble-libs.nix b/pkgs/development/mobile/pebblesdk/pebble-libs.nix
> @@ -0,0 +1,59 @@
> +{ pkgs, python27Packages }:
> +
> +rec {
> +  libpebble2 = python27Packages.buildPythonPackage rec {
> +    name = "${pname}-${version}";
> +    pname = "libpebble2";
> +    version = "0.0.26";
> +    src = python27Packages.fetchPypi {

If this is even on PyPI, why didn't you put it in `python-packages.nix`?
