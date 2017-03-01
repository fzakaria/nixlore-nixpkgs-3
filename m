From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager_dmenu: init at unstable-2017-04-13
Date: Wed, 01 Mar 2017 08:23:15 +0000
Message-ID: <23321.rc103631048@nixpkgs.nixlore.dev>
In-Reply-To: <23321.patch.4c6d267ae888@nixpkgs.nixlore.dev>
References: <23321@nixpkgs.nixlore.dev> <23321.patch.4c6d267ae888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23321#discussion_r103631048
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager_dmenu/default.nix b/pkgs/tools/networking/networkmanager_dmenu/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, glib, fetchFromGitHub, networkmanager, python3Packages
> +, gobjectIntrospection, dmenu, makeWrapper }:
> +
> +let inherit (python3Packages) python pygobject3;
> +in stdenv.mkDerivation rec {
> +  name = "networkmanager_dmenu-${version}";
> +  version = "git-20170301";

Please use `networkmanager_dmenu-unstable-<commit_date>` (example: `networkmanager_dmenu-unstable-2014-09-23`) for unstable packages here.
(Side note for other maintainers: The package maintainer seems to be not eager to do regularly releases. He maintains a git-based Archlinux package.)
