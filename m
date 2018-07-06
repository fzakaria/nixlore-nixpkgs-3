From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnu-pw-mgr: init 2.3.2
Date: Fri, 06 Jul 2018 08:44:01 +0000
Message-ID: <43100.rc200587527@nixpkgs.nixlore.dev>
In-Reply-To: <43100.patch.e921aa02b198@nixpkgs.nixlore.dev>
References: <43100@nixpkgs.nixlore.dev> <43100.patch.e921aa02b198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43100#discussion_r200587527
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnu-pw-mgr/default.nix b/pkgs/tools/security/gnu-pw-mgr/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, lib, fetchurl, autogen, gnulib }:
> +
> +stdenv.mkDerivation {
> +  name = "gnu-pw-mgr-2.3.2";
> +  src = fetchurl {
> +    url = "http://ftp.gnu.org/gnu/gnu-pw-mgr/gnu-pw-mgr-2.3.2.tar.xz";

Please use `${name}` in here.
