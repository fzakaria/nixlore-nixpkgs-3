From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: fix build
Date: Sat, 05 Oct 2019 12:17:59 +0000
Message-ID: <70455.rc331744862@nixpkgs.nixlore.dev>
In-Reply-To: <70455.rc331744827@nixpkgs.nixlore.dev>
References: <70455@nixpkgs.nixlore.dev> <70455.rc331744827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70455#discussion_r331744862
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcouchbase/default.nix b/pkgs/development/libraries/libcouchbase/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchFromGitHub, cmake, pkgconfig, libevent, openssl}:
> +{ stdenv, fetchFromGitHub, cmake, pkgconfig, libevent, openssl, fetchpatch }:

Good catch! Forgot to remove this after I realized that the patch can't be applied to 2.10.4 as-is :smile:
