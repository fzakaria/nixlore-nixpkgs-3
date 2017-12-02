From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcal: init at 4.1
Date: Sat, 02 Dec 2017 23:01:34 +0000
Message-ID: <32255.rc154509487@nixpkgs.nixlore.dev>
In-Reply-To: <32255.patch.618b953b9b13@nixpkgs.nixlore.dev>
References: <32255@nixpkgs.nixlore.dev> <32255.patch.618b953b9b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32255#discussion_r154509487
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gcal/default.nix b/pkgs/applications/misc/gcal/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchurl, pkgconfig, ncurses, perl, less }:
> +
> +stdenv.mkDerivation rec {
> +  name = "gcal-${version}";
> +  version = "4.1";
> +
> +  src = fetchurl {
> +    url = "https://ftp.gnu.org/gnu/gcal/${name}.tar.xz";

Use `mirror://gnu`.
