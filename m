From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtkeychain: 0.7.0 -> 0.8.0, fix darwin build
Date: Sun, 18 Mar 2018 19:40:59 +0000
Message-ID: <36834.rc175301019@nixpkgs.nixlore.dev>
In-Reply-To: <36834.rc173905508@nixpkgs.nixlore.dev>
References: <36834@nixpkgs.nixlore.dev> <36834.rc173905508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36834#discussion_r175301019
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtkeychain/default.nix b/pkgs/development/libraries/qtkeychain/default.nix
> @@ -1,13 +1,15 @@
> [...]
>  
>  assert withQt5 -> qtbase != null;
>  assert withQt5 -> qttools != null;
> +assert stdenv.isDarwin -> darwin != null;
>  
>  stdenv.mkDerivation rec {
>    name = "qtkeychain-${if withQt5 then "qt5" else "qt4"}-${version}";
> -  version = "0.7.0";

Fetches are hash-addressed ("fixed-output" in our terminology).  If you have the specified hash in nix store, it will be used without any further checks.
