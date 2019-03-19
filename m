From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olive-editor: init at 0.0.1
Date: Tue, 19 Mar 2019 20:16:28 +0000
Message-ID: <57867.rc267078222@nixpkgs.nixlore.dev>
In-Reply-To: <57867.patch.30b46d0f8dc1@nixpkgs.nixlore.dev>
References: <57867@nixpkgs.nixlore.dev> <57867.patch.30b46d0f8dc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57867#discussion_r267078222
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/olive-editor/default.nix b/pkgs/applications/video/olive-editor/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, fetchFromGitHub, pkgconfig, which, qt5, frei0r, opencolorio, ffmpeg-full  }:
> +
> +stdenv.mkDerivation
> +{
> +  pname = "olive-editor";
> +
> +  version = "2019-03-18";

> https://nixos.org/nixpkgs/manual/#sec-package-naming

> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23". 

So you just need the `unstable` as a part of `version`. Note the docs don't say that because we haven't updated the docs.
