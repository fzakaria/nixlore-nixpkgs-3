From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vokoscreen-beta: init at 2.5.8
Date: Mon, 06 May 2019 21:32:05 +0000
Message-ID: <61053.rc281371164@nixpkgs.nixlore.dev>
In-Reply-To: <61053.patch.551162bf60fb@nixpkgs.nixlore.dev>
References: <61053@nixpkgs.nixlore.dev> <61053.patch.551162bf60fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61053#discussion_r281371164
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vokoscreen-beta/default.nix b/pkgs/applications/video/vokoscreen-beta/default.nix
> @@ -0,0 +1,54 @@
> +{ stdenv, fetchFromGitHub
> +, pkgconfig, qtbase, qttools, qmake, qtmultimedia, qtx11extras, alsaLib, libv4l, libXrandr
> +, ffmpeg
> +}:
> +
> +stdenv.mkDerivation rec {
> +
> +  version = "2.5.8-beta";

> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".
