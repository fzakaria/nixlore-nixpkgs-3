From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Make python{2,3} version explicit
Date: Sun, 05 Aug 2018 15:43:59 +0000
Message-ID: <44446.rc207740536@nixpkgs.nixlore.dev>
In-Reply-To: <44446.patch.1ba3d8b7d178@nixpkgs.nixlore.dev>
References: <44446@nixpkgs.nixlore.dev> <44446.patch.1ba3d8b7d178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44446#discussion_r207740536
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailman/default.nix b/pkgs/servers/mail/mailman/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchurl, python, pythonPackages }:
> +{ stdenv, fetchurl, python2, python2Packages }:

This should better only be `python2` and instead of `python2Packages` we can then use `python2.pkgs`.
