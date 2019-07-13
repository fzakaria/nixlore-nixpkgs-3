From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdlib: init at 1.4.0
Date: Sat, 13 Jul 2019 12:36:16 +0000
Message-ID: <64685.rc303203988@nixpkgs.nixlore.dev>
In-Reply-To: <64685.patch.3f533508d810@nixpkgs.nixlore.dev>
References: <64685@nixpkgs.nixlore.dev> <64685.patch.3f533508d810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64685#discussion_r303203988
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tdlib/default.nix b/pkgs/development/libraries/tdlib/default.nix
> @@ -0,0 +1,23 @@
> +{ fetchFromGitHub, gperf, openssl, readline, zlib, cmake, stdenv }:
> +
> +stdenv.mkDerivation rec {
> +  version = "1.4.0";
> +  pname = "tdlib-${version}";

when `pname` and `version` are used `mkDerivation` automatically sets `name = ${pname}-${version}` and so this line should just be `pname = "tdlib";`
