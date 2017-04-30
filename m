From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager_dmenu: init at unstable-2017-04-13
Date: Sun, 30 Apr 2017 17:52:21 +0000
Message-ID: <23321.rc114080575@nixpkgs.nixlore.dev>
In-Reply-To: <23321.patch.4c6d267ae888@nixpkgs.nixlore.dev>
References: <23321@nixpkgs.nixlore.dev> <23321.patch.4c6d267ae888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23321#discussion_r114080575
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager_dmenu/default.nix b/pkgs/tools/networking/networkmanager_dmenu/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, glib, fetchFromGitHub, networkmanager, python3Packages
> +, gobjectIntrospection, dmenu }:
> +
> +let inherit (python3Packages) python pygobject3;
> +in stdenv.mkDerivation rec {
> +  name = "networkmanager_dmenu-${version}";
> +  version = "unstable-2017-04-13";

I don't want to get into the package naming / versioning, but I'd just like to point out that Nix (as in "nix-env -u pkg") will see this as name=networkmanager_dmenu-unstable, version=2017-04-13. So you might want to move that "unstable" string into the name attribute, so that Nix and the attributes agree with each other.

(Nix doesn't look at the version attribute, it parses version info from the package name.)
