From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotty: init at 0.4.0-RC1
Date: Wed, 15 Nov 2017 15:30:33 +0000
Message-ID: <31478.rc151159678@nixpkgs.nixlore.dev>
In-Reply-To: <31478.rc151158507@nixpkgs.nixlore.dev>
References: <31478@nixpkgs.nixlore.dev> <31478.rc151158507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31478#discussion_r151159678
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scala/dotty.nix b/pkgs/development/compilers/scala/dotty.nix
> @@ -0,0 +1,46 @@
> +{ stdenv, fetchurl, makeWrapper, jre }:
> +
> +stdenv.mkDerivation rec {
> +  version = "0.4.0-RC1";
> +  name = "dotty-${version}";
> +
> +  src = fetchurl {

@disassembler This is a prebuilt release, to make this derivation build completely from source would require a lot of non-trivial work.
