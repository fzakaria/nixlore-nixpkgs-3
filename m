From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Libprefixed to multioutput/heimdal
Date: Thu, 21 Jun 2018 00:32:40 +0000
Message-ID: <42295.rc196981716@nixpkgs.nixlore.dev>
In-Reply-To: <42295.patch.5a59d5e13143@nixpkgs.nixlore.dev>
References: <42295@nixpkgs.nixlore.dev> <42295.patch.5a59d5e13143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42295#discussion_r196981716
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/heimdal.nix b/pkgs/development/libraries/kerberos/heimdal.nix
> @@ -76,14 +66,27 @@ stdenv.mkDerivation rec {
>      (cd lib/hcrypto; make -j $NIX_BUILD_CORES)
>    '';
>  
> +  # FIXME: share/info hits $bin, IDK why, but I decide is to minor to block

You can add an `info` output for the info pages.
