From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcachegrind: init at 16.12.3
Date: Tue, 14 Mar 2017 07:36:59 +0000
Message-ID: <23812.rc105841846@nixpkgs.nixlore.dev>
In-Reply-To: <23812.rc105813822@nixpkgs.nixlore.dev>
References: <23812@nixpkgs.nixlore.dev> <23812.rc105813822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23812#discussion_r105841846
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/qcachegrind/default.nix b/pkgs/development/tools/analysis/qcachegrind/default.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, fetchurl, bash, cmake, qt57, graphviz,  qmakeHook, makeQtWrapper, makeWrapper }:
> +
> +stdenv.mkDerivation rec {
> +  name = "kcachegrind-${version}";
> +  version = "16.12.2";
> +
> +  src = fetchurl {
> +    url = "http://download.kde.org/stable/applications/${version}/src/${name}.tar.xz";

I am not sure if it is possible at all to provide linux+macos outputs through the `kdeWrapper`. I think it is best for bost OSes to have the two packages separate, since the `CMakelists.txt` for linux depend on `find_library(kde4)` which will never work on MacOS. Thus, a simple separate qcachegrind package for non-linux users will be the alternative.
