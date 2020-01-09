From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librecad: fix build
Date: Thu, 09 Jan 2020 01:34:25 +0000
Message-ID: <77348.rc364524455@nixpkgs.nixlore.dev>
In-Reply-To: <77348.patch.e0f6da5655b5@nixpkgs.nixlore.dev>
References: <77348@nixpkgs.nixlore.dev> <77348.patch.e0f6da5655b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77348#discussion_r364524455
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/librecad/default.nix b/pkgs/applications/misc/librecad/default.nix
> @@ -1,8 +1,19 @@
> -{ mkDerivation, lib, fetchFromGitHub, installShellFiles, pkgconfig, runtimeShell
> -, qtbase, qtsvg, qttools, qmake
> -, boost, muparser }:
> -
> -mkDerivation rec {
> +{
> +  boost
> +, fetchFromGitHub

This should be
```
{ boost
, fetchFromGitHub
, you get the idea
```
