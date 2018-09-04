From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-applet-volumewin7mixer: init at v23
Date: Tue, 04 Sep 2018 15:41:12 +0000
Message-ID: <46045.rc214966366@nixpkgs.nixlore.dev>
In-Reply-To: <46045.patch.aadd5b3f55cf@nixpkgs.nixlore.dev>
References: <46045@nixpkgs.nixlore.dev> <46045.patch.aadd5b3f55cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46045#discussion_r214966366
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plasma-applet-volumewin7mixer/default.nix b/pkgs/applications/misc/plasma-applet-volumewin7mixer/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, cmake, extra-cmake-modules, plasma-framework, kwindowsystem, fetchFromGitHub, }:
> +
> +let version = "23"; in

Most packages integrate the `version` attribute into the attribute set passed to `mkDerivation`. This can be done by writing `rec` before the attribute set.

    stdenv.mkDerivation rec {
      name = "plasma-applet-volumewin7mixer-${version}";
      version = "23";

Also you should interpolate the version into the name.
