From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makemkv: modernize derivation
Date: Wed, 31 Jul 2019 02:10:52 +0000
Message-ID: <65608.rc309014057@nixpkgs.nixlore.dev>
In-Reply-To: <65608.patch.2240ddcf8c49@nixpkgs.nixlore.dev>
References: <65608@nixpkgs.nixlore.dev> <65608.patch.2240ddcf8c49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65608#discussion_r309014057
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/makemkv/default.nix b/pkgs/applications/video/makemkv/default.nix
> @@ -1,34 +1,48 @@
> [...]
> -  ver = "1.14.4";
> -  builder = ./builder.sh;
> +mkDerivation rec {
> +  pname = "makemkv";
> +  version = "1.14.4";
>  
>    # Using two URLs as the first one will break as soon as a new version is released
>    src_bin = fetchurl {

src_bin and src_oss should move into a let expression - they shouldn't be "polluting" the attributes of the derivation.
