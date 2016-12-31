From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndjbdns: build from latest sources which adds Darwin compatibility
Date: Sat, 31 Dec 2016 14:09:45 +0000
Message-ID: <17364.rc94274137@nixpkgs.nixlore.dev>
In-Reply-To: <17364.patch.67337972484f@nixpkgs.nixlore.dev>
References: <17364@nixpkgs.nixlore.dev> <17364.patch.67337972484f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17364#discussion_r94274137
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ndjbdns/default.nix b/pkgs/tools/networking/ndjbdns/default.nix
> @@ -1,25 +1,30 @@
> -{ stdenv, fetchurl, systemd, pkgconfig }:
> +{ stdenv, fetchFromGitHub, autoreconfHook, systemd, pkgconfig }:
> +
> +with stdenv.lib;
>  
>  stdenv.mkDerivation rec {
>    version = "1.06";

Looks to me like the delta contains only minor changes, primarily related to the build process or compat.
