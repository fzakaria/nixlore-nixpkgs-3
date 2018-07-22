From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Openssl in coreutils makes *sum programs much faster (RFC)
Date: Sun, 22 Jul 2018 23:20:42 +0000
Message-ID: <43983.rc204258773@nixpkgs.nixlore.dev>
In-Reply-To: <43983.patch.322b2043f92b@nixpkgs.nixlore.dev>
References: <43983@nixpkgs.nixlore.dev> <43983.patch.322b2043f92b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43983#discussion_r204258773
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -1,5 +1,6 @@
>  { stdenv, lib, buildPackages
>  , autoreconfHook, texinfo, fetchurl, perl, xz, libiconv, gmp ? null
> +, openssl ? null

You shouldn't need the default. openssl will always be defined in a callPackage.
