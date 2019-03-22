From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-desktop: init at 1.0.4
Date: Fri, 22 Mar 2019 21:27:57 +0000
Message-ID: <57838.rc268345490@nixpkgs.nixlore.dev>
In-Reply-To: <57838.rc268288964@nixpkgs.nixlore.dev>
References: <57838@nixpkgs.nixlore.dev> <57838.rc268288964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57838#discussion_r268345490
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix b/pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix
> @@ -0,0 +1,79 @@
> +{ stdenv, fetchFromGitHub, yarn2nix, makeDesktopItem, electron, riot-web }:
> +
> +let
> +  executableName = "riot-desktop";
> +  version = "1.0.4";
> +  riot-web-src = fetchFromGitHub {

The `riot-web` package isn't built from source and downloads a prebuilt tarball instead, which is not usable here.

I attempted building `riot-web` from source as well, but "riot's build script does unconventional things", to quote the developers (see https://github.com/NixOS/nixpkgs/pull/57838#issuecomment-473959486)
