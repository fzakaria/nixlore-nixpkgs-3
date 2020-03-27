From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] picard: add optional qtmultimedia dependency
Date: Fri, 27 Mar 2020 17:50:41 +0000
Message-ID: <83482.rc399440744@nixpkgs.nixlore.dev>
In-Reply-To: <83482.rc399158537@nixpkgs.nixlore.dev>
References: <83482@nixpkgs.nixlore.dev> <83482.rc399158537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83482#discussion_r399440744
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/picard/default.nix b/pkgs/applications/audio/picard/default.nix
> @@ -1,7 +1,12 @@
> -{ stdenv, python3Packages, fetchFromGitHub, gettext, chromaprint, qt5 }:
> +{ stdenv, python3Packages, fetchFromGitHub, gettext, chromaprint, qt5, enablePlayback ? false }:

That got fixed now thanks to missing gstreamer plugins I added as well.
