From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Fri, 05 Apr 2019 21:54:13 +0000
Message-ID: <55422.rc272755215@nixpkgs.nixlore.dev>
In-Reply-To: <55422.patch.81e02cf02d18@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.patch.81e02cf02d18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r272755215
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ethash/default.nix b/pkgs/development/libraries/ethash/default.nix
> @@ -0,0 +1,59 @@
> +{ stdenv, fetchFromGitHub, cmake, boost, cryptopp, opencl-headers, opencl-info,
> +  openmpi, ocl-icd, mesa, gbenchmark, gtest }:
> +
> +stdenv.mkDerivation rec {
> +  name = "${pname}-${version}";

No need to set this anymore in todays nixpkgs, gets set automatically if you have `pname` and `version` set.
