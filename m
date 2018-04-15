From: "bdarnell" <bdarnell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: refactor and 1.1.5->2.0.0
Date: Sun, 15 Apr 2018 19:29:04 +0000
Message-ID: <38968.rc181593997@nixpkgs.nixlore.dev>
In-Reply-To: <38968.rc181592938@nixpkgs.nixlore.dev>
References: <38968@nixpkgs.nixlore.dev> <38968.rc181592938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38968#discussion_r181593997
X-GitHub-Login: bdarnell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/cockroachdb/default.nix b/pkgs/servers/sql/cockroachdb/default.nix
> @@ -1,35 +1,40 @@
> -{ stdenv, buildGoPackage, fetchurl, cmake, xz, which, autoconf }:
> +{ stdenv, buildGoPackage, fetchurl, go, cmake, which, autoconf, libedit }:
>  
> -buildGoPackage rec {
> +stdenv.mkDerivation rec {

Ah, OK. In that case #38662 should be preferred, then.
