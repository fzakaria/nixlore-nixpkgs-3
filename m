From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Trojita: PGP decryption support
Date: Mon, 23 Sep 2019 07:01:15 +0000
Message-ID: <67932.rc326968406@nixpkgs.nixlore.dev>
In-Reply-To: <67932.patch.6d03ad2fec92@nixpkgs.nixlore.dev>
References: <67932@nixpkgs.nixlore.dev> <67932.patch.6d03ad2fec92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67932#discussion_r326968406
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kf5gpgmepp/default.nix b/pkgs/development/libraries/kf5gpgmepp/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, lib, fetchgit, cmake, kdeFrameworks, qt5, boost, gpgme }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "kf5gpgmepp";
> +  version = "16.08.3";
> +
> +  src = fetchgit {
> +    url = "git://anongit.kde.org/gpgmepp.git";

Https is preferred here: https://anongit.kde.org/gpgmepp.git
