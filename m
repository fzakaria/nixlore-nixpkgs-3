From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haproxy: PCRE and LUA support as configurable options
Date: Thu, 23 Mar 2017 22:10:00 +0000
Message-ID: <24248.rc107796299@nixpkgs.nixlore.dev>
In-Reply-To: <24248.patch.34f3db275674@nixpkgs.nixlore.dev>
References: <24248@nixpkgs.nixlore.dev> <24248.patch.34f3db275674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24248#discussion_r107796299
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/haproxy/default.nix b/pkgs/tools/networking/haproxy/default.nix
> @@ -1,4 +1,8 @@
> -{ stdenv, pkgs, fetchurl, openssl, zlib }:
> +{ useLua ? false

I think using `!stdenv.isDarwin` here is a bit nicer then doing it top level.
