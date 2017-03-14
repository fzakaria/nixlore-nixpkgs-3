From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcachegrind: init at 16.12.3
Date: Tue, 14 Mar 2017 07:32:23 +0000
Message-ID: <23812.rc105841298@nixpkgs.nixlore.dev>
In-Reply-To: <23812.rc105783751@nixpkgs.nixlore.dev>
References: <23812@nixpkgs.nixlore.dev> <23812.rc105783751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23812#discussion_r105841298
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

the name is needed for the url and qcachegrind is a subpackage of kcachegrind for non-kde-environments.
