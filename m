From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simpleitk: init at 1.1.0 (note this only builds the C++ libs, not the Python/Lua/... bindings)
Date: Mon, 17 Jul 2017 20:11:30 +0000
Message-ID: <27451.rc127812092@nixpkgs.nixlore.dev>
In-Reply-To: <27451.patch.bfa98e5c86f3@nixpkgs.nixlore.dev>
References: <27451@nixpkgs.nixlore.dev> <27451.patch.bfa98e5c86f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27451#discussion_r127812092
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/simpleitk/default.nix b/pkgs/development/libraries/simpleitk/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchurl, cmake, git, swig, lua, itk }:
> +
> +stdenv.mkDerivation rec {
> +  _name    = "simpleitk";

The use of the underscore is non-standard. Instead, use either a `let` expression or arguments that are commonly used, like `pname` and `version`.
