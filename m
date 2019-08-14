From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyscard: fix darwin build, remove pcsc library mixing
Date: Wed, 14 Aug 2019 14:18:20 +0000
Message-ID: <65163.rc313899744@nixpkgs.nixlore.dev>
In-Reply-To: <65163.rc305579315@nixpkgs.nixlore.dev>
References: <65163@nixpkgs.nixlore.dev> <65163.rc305579315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65163#discussion_r313899744
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscard/default.nix b/pkgs/development/python-modules/pyscard/default.nix
> @@ -9,24 +17,28 @@ buildPythonPackage rec {
> [...]
>  
> -  postPatch = ''
> -    sed -e 's!"libpcsclite\.so\.1"!"${stdenv.lib.getLib pcsclite}/lib/libpcsclite.so.1"!' \
> -        -i smartcard/scard/winscarddll.c
> +  postPatch = if withApplePCSC then ''
> +    substituteInPlace smartcard/scard/winscarddll.c \
> +      --replace "/System/Library/Frameworks/PCSC.framework/PCSC" \
> +                "${PCSC}/Library/Frameworks/PCSC.framework/PCSC"

If we ever get sandboxing enabled by default, it will be necessary to have the latter to ensure that Nix includes the correct framework.
