From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp-utilities: init at 4.17.1
Date: Tue, 09 Jul 2019 01:47:49 +0000
Message-ID: <64453.rc301366398@nixpkgs.nixlore.dev>
In-Reply-To: <64453.patch.780b84189df1@nixpkgs.nixlore.dev>
References: <64453@nixpkgs.nixlore.dev> <64453.patch.780b84189df1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64453#discussion_r301366398
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cpp-utilities/default.nix b/pkgs/development/libraries/cpp-utilities/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, cmake, cppunit }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "cpp-utilities";
> +  name = "${pname}-${version}";

you don't need `name`, it will be generated from pname and version
