From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Wed, 22 Aug 2018 09:51:36 +0000
Message-ID: <45432.rc211895041@nixpkgs.nixlore.dev>
In-Reply-To: <45432.rc211815808@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev> <45432.rc211815808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#discussion_r211895041
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -24,15 +24,15 @@ let
>        # FIXME: a proper mirror, though tarballs.nixos.org saves this case ATM

The sources for the binary in this file (`bin.nix`) should be ok, they are archived by release date and should be stable enough. 

The issue is with the thousands of package source tarballs (see `default.nix`), which are not under version control. For packages, the upstream package database file and our generated `pkgs.nix` now both use unmodified `sha512` hashes of the downloaded `.tar.xz` files - so maybe uploading them to `tarballs.nixos.org` could work now?
