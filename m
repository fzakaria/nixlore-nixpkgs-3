From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumsi: Init at unstable-2018-12-12
Date: Tue, 16 Jul 2019 00:50:12 +0000
Message-ID: <55532.rc303691416@nixpkgs.nixlore.dev>
In-Reply-To: <55532.rc303201079@nixpkgs.nixlore.dev>
References: <55532@nixpkgs.nixlore.dev> <55532.rc303201079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55532#discussion_r303691416
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mumlib/default.nix b/pkgs/development/libraries/mumlib/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, lib, fetchFromGitHub, cmake, pkgconfig
> +, boost, openssl, log4cpp, libopus, protobuf }:
> +with lib; stdenv.mkDerivation rec {
> +  name = "mumlib-${version}";
> +  version = "git-2019-02-10";

@dasJ Oops! I missed this first time around. As you likely know now the date you should supply is the date of the revision, not the date you packaged the software.
