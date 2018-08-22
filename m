From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Wed, 22 Aug 2018 02:47:29 +0000
Message-ID: <45432.rc211815808@nixpkgs.nixlore.dev>
In-Reply-To: <45432.patch.831551a9a19b@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev> <45432.patch.831551a9a19b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#discussion_r211815808
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -24,15 +24,15 @@ let
>        # FIXME: a proper mirror, though tarballs.nixos.org saves this case ATM

IIRC tarballs.nixos.org does not add everything automatically to the content-address source store; a maintainer has to run this:
https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/copy-tarballs.pl

Finding broken/moved tarballs should be easier now, because we're using upstream's `sha512` hashes as published on CTAN instead of adding the layer of indirection to download -> verify -> re-hash with `sha1`; but nevertheless it'd be nice to have the ability to fetch the missing source tarballs from Hydra!
