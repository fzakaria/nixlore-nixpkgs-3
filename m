From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haproxy: Cleaning up and enable LUA and PCRE
Date: Thu, 16 Mar 2017 21:43:38 +0000
Message-ID: <23901.rc106539066@nixpkgs.nixlore.dev>
In-Reply-To: <23901.patch.608b42ea9f19@nixpkgs.nixlore.dev>
References: <23901@nixpkgs.nixlore.dev> <23901.patch.608b42ea9f19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23901#discussion_r106539066
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/haproxy/default.nix b/pkgs/tools/networking/haproxy/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, pkgs, fetchurl, openssl, zlib }:
> +{ stdenv, pkgs, fetchurl, lua5_3, openssl, pcre, zlib }:

I think it might be nice to have `useLua` and `usePcre` options so this can be customized with an override.
