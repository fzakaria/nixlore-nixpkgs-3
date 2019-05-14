From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [r19.03] k2pdfopt: patch custom leptonica with security fixes
Date: Tue, 14 May 2019 22:04:10 +0000
Message-ID: <61476.rc284018741@nixpkgs.nixlore.dev>
In-Reply-To: <61476.rc283777612@nixpkgs.nixlore.dev>
References: <61476@nixpkgs.nixlore.dev> <61476.rc283777612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61476#discussion_r284018741
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/k2pdfopt/default.nix b/pkgs/applications/misc/k2pdfopt/default.nix
> @@ -57,7 +57,28 @@ stdenv.mkDerivation rec {
>        prePatch = ''
>          cp ${src}/leptonica_mod/{allheaders.h,dewarp2.c,leptwin.c} src/
>        '';
> -      patches = [];

Ah no I forgot to mention why we can't do that - it's because the CVE patches on vanilla leptonica are preceded by a build-system fix which fails to apply on 1.74.4.
