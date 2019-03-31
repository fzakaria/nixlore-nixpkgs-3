From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: enable latest version on Darwin
Date: Sun, 31 Mar 2019 02:38:52 +0000
Message-ID: <58513.rc270647896@nixpkgs.nixlore.dev>
In-Reply-To: <58513.patch.3923b9e193db@nixpkgs.nixlore.dev>
References: <58513@nixpkgs.nixlore.dev> <58513.patch.3923b9e193db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58513#discussion_r270647896
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10273,13 +10273,9 @@ in
>                then callPackage ../development/libraries/gnu-efi { }
>              else null;
>  
> -  gnutls = callPackage
> -    (if stdenv.isDarwin
> -      # Avoid > 3.5.10 due to frameworks for now; see discussion on:
> -      # https://github.com/NixOS/nixpkgs/commit/d6454e6a1
> -      then ../development/libraries/gnutls/3.5.10.nix

You will need to remove this file now as it is not referenced by anything else.
