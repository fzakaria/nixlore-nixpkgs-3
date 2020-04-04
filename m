From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] riot-desktop: wrap with wrapGAppsHook
Date: Sat, 04 Apr 2020 22:23:18 +0000
Message-ID: <84285.rc403543565@nixpkgs.nixlore.dev>
In-Reply-To: <84285.patch.fe6addbbf717@nixpkgs.nixlore.dev>
References: <84285@nixpkgs.nixlore.dev> <84285.patch.fe6addbbf717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84285#discussion_r403543565
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix b/pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix
> @@ -1,7 +1,4 @@
> -{ stdenv, fetchFromGitHub
> -, makeWrapper, makeDesktopItem, mkYarnPackage
> -, electron_7, riot-web, gtk3,
> -}:
> +{ pkgs, stdenv, fetchFromGitHub, makeWrapper, makeDesktopItem, electron_7, riot-web, mkYarnPackage, wrapGAppsHook, glib, gtk3 }:

I don't really like this: it makes the diff really hard to read. :(
