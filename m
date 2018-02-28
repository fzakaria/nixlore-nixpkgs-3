From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccache: 3.3.5 -> 3.4.1
Date: Wed, 28 Feb 2018 08:25:50 +0000
Message-ID: <36110.rc171169987@nixpkgs.nixlore.dev>
In-Reply-To: <36110.patch.dba71d8659db@nixpkgs.nixlore.dev>
References: <36110@nixpkgs.nixlore.dev> <36110.patch.dba71d8659db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36110#discussion_r171169987
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ccache/default.nix b/pkgs/development/tools/misc/ccache/default.nix
> @@ -1,18 +1,23 @@
> -{ stdenv, fetchurl, fetchpatch, runCommand, zlib, makeWrapper }:
> +{ stdenv, fetchurl, fetchpatch, runCommand, perl, gcc, zlib, makeWrapper }:

Is there a particular reason why gcc is a native build input? gcc should be part of stdenv.
