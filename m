From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [r19.03] k2pdfopt: patch custom leptonica with security fixes
Date: Tue, 14 May 2019 12:43:57 +0000
Message-ID: <61476.rc283777612@nixpkgs.nixlore.dev>
In-Reply-To: <61476.patch.3a0628c323fa@nixpkgs.nixlore.dev>
References: <61476@nixpkgs.nixlore.dev> <61476.patch.3a0628c323fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61476#discussion_r283777612
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/k2pdfopt/default.nix b/pkgs/applications/misc/k2pdfopt/default.nix
> @@ -57,7 +57,28 @@ stdenv.mkDerivation rec {
>        prePatch = ''
>          cp ${src}/leptonica_mod/{allheaders.h,dewarp2.c,leptwin.c} src/
>        '';
> -      patches = [];

Since we already patch the base `leptonica` in 19.03 (unlike master), wouldn't it be enough to just remove `patches = [];` so that it doesn't override it and inherit patches?
