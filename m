From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proselint: init at 0.8.0
Date: Wed, 01 Mar 2017 16:12:14 +0000
Message-ID: <23283.rc103721770@nixpkgs.nixlore.dev>
In-Reply-To: <23283.patch.0904cf034cda@nixpkgs.nixlore.dev>
References: <23283@nixpkgs.nixlore.dev> <23283.patch.0904cf034cda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23283#discussion_r103721770
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/proselint/default.nix b/pkgs/tools/text/proselint/default.nix
> @@ -0,0 +1,20 @@
> +{ stdenv, fetchurl, buildPythonApplication, click, future, six }:
> +
> +buildPythonApplication rec {
> +  name = "proselint-${version}";
> +  version = "0.8.0";
> +
> +  src = fetchurl {
> +    url = "mirror://pypi/s/proselint/${name}.tar.gz";

I get a 404 error with this URL. Should this be
mirror://pypi/p/proselint/${name}.tar.gz
instead? (Replace /s/ with /p/)
