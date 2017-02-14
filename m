From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] syslog-ng: 3.6.2 -> 3.9.1
Date: Tue, 14 Feb 2017 10:32:38 +0000
Message-ID: <22752.rc101003239@nixpkgs.nixlore.dev>
In-Reply-To: <22752.patch.e38f7c625e58@nixpkgs.nixlore.dev>
References: <22752@nixpkgs.nixlore.dev> <22752.patch.e38f7c625e58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22752#discussion_r101003239
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/syslog-ng/default.nix b/pkgs/tools/system/syslog-ng/default.nix
> @@ -1,17 +1,39 @@
> [...]
> +{ stdenv, fetchgit, autoconf, autoconf-archive, automake, libtool, flex, openssl
> +, eventlog, pkgconfig, glib, python, systemd, perl
> +, riemann_c_client, protobufc, pcre, yacc, which }:
>  
> -stdenv.mkDerivation rec {
> -  name = "syslog-ng-${version}";
> +stdenv.mkDerivation {
> +  name = "syslog-ng-3.9.1";

Please leave `version`. It was discussed (admittedly a long time ago and it'd be difficult to find) that we might move to using it insttead of parsing `name` some day; it'd definitely be easier to move if most packages already contain it. Disclosure: I want it to happen very much as current way seems ugly to me ^_^
