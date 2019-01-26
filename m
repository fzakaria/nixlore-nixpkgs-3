From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.coq-extensible-records: init at 1.2.0
Date: Sat, 26 Jan 2019 03:40:41 +0000
Message-ID: <54602.rc251186782@nixpkgs.nixlore.dev>
In-Reply-To: <54602.patch.93f3b5333eea@nixpkgs.nixlore.dev>
References: <54602@nixpkgs.nixlore.dev> <54602.patch.93f3b5333eea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54602#discussion_r251186782
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coq-extensible-records/default.nix b/pkgs/development/coq-modules/coq-extensible-records/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchurl, coq }:
> +
> +stdenv.mkDerivation {
> +  name = "coq${coq.coq-version}-coq-extensible-records-1.2.0";
> +
> +  src = fetchurl {
> +    url = https://github.com/gmalecha/coq-extensible-records/archive/1.2.0.tar.gz;

Please use `fetchzip` or `fetchFromGitHub` (in case this tarball is regenerated, the meta-data of the files it holds may change, which is enough to invalidate the hash computed by `fetchurl`).
