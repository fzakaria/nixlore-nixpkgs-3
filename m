From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefitool: init at 0.25.1
Date: Thu, 01 Nov 2018 09:57:42 +0000
Message-ID: <45963.rc229990458@nixpkgs.nixlore.dev>
In-Reply-To: <45963.rc224964144@nixpkgs.nixlore.dev>
References: <45963@nixpkgs.nixlore.dev> <45963.rc224964144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45963#discussion_r229990458
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/uefitool/default.nix b/pkgs/applications/misc/uefitool/default.nix
> @@ -0,0 +1,47 @@
> +{ stdenv, fetchurl, qmake, zip }:
> +
> +stdenv.mkDerivation rec {
> +  name = "UEFITool-${version}";
> +  version = "0.25.1";
> +
> +  src = fetchurl {

`fetchzip` is for any archive, not just ZIP. GitHub may (and sometimes does) recompress revision archives, so this will break unless we checksum contents rather than archive itself.
