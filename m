From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Fix AArch64 build
Date: Fri, 28 Feb 2020 16:34:09 +0000
Message-ID: <81211.rc385796365@nixpkgs.nixlore.dev>
In-Reply-To: <81211.patch.d4446c563d5d@nixpkgs.nixlore.dev>
References: <81211@nixpkgs.nixlore.dev> <81211.patch.d4446c563d5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81211#discussion_r385796365
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -94,14 +94,15 @@ stdenv.mkDerivation ({
> [...]
>      (fetchpatch {
>        url = "https://raw.githubusercontent.com/archlinuxarm/PKGBUILDs/09c7fa0dc1d87922e3b464c0fa084df1227fca79/extra/firefox/build-arm-libopus.patch";
>        sha256 = "1zg56v3lc346fkzcjjx21vjip2s9hb2xw4pvza1dsfdnhsnzppfp";
>      })
> +    # https://phabricator.services.mozilla.com/D60667
> +    (fetchpatch {
> +      url = "https://hg.mozilla.org/mozilla-central/raw-rev/b3d8b08265b800165d684281d19ac845a8ff9a66";
> +      sha256 = "sha256-94jlP07t9kC5t9f4y0pWQt4V/fa0SkZfTsFQfXg5miw=";

This should be either `hash = "<sri-hash>"` or `sha256 = "<sha256-hash-in-base-16-or-32>`". Saying sha256 twice is redundant (and probably shouldn't be allowed...).
