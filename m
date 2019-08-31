From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ectool: init at 4.9
Date: Sat, 31 Aug 2019 03:18:13 +0000
Message-ID: <66494.rc319709439@nixpkgs.nixlore.dev>
In-Reply-To: <66494.patch.25923639dbcb@nixpkgs.nixlore.dev>
References: <66494@nixpkgs.nixlore.dev> <66494.patch.25923639dbcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66494#discussion_r319709439
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ectool/default.nix b/pkgs/tools/misc/ectool/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "ectool";
> +  version = "4.9";
> +
> +  src = fetchurl {
> +    url = "https://coreboot.org/releases/coreboot-${version}.tar.xz";

If in the future another package is added for `coreboot` utils, it would probably be best if there was a package that was just all of them.
