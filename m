From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] testdisk: deduplicating testdisk/photorec
Date: Wed, 02 Oct 2019 12:35:23 +0000
Message-ID: <69945.rc330522757@nixpkgs.nixlore.dev>
In-Reply-To: <69945.patch.bda58c465d57@nixpkgs.nixlore.dev>
References: <69945@nixpkgs.nixlore.dev> <69945.patch.bda58c465d57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69945#discussion_r330522757
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/testdisk/default.nix b/pkgs/tools/system/testdisk/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +assert enableNtfs -> ntfs3g != null;
> +assert enableExtFs -> e2fsprogs != null;
> +assert enableEwf -> libewf != null;
> +assert enableQt -> qtbase != null;
> +assert enableQt -> qttools != null;
> +assert enableQt -> qwt != null;
> +
> +mkDerivation rec {

This brings in a qt dependency even if `enableQt = false`. It shoud be `(if enableQt then mkDerivation else stdenv.mkDerivation)`, I think
