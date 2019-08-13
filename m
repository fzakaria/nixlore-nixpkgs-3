From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quassel: use wrapQtAppsHook for the client
Date: Tue, 13 Aug 2019 14:48:40 +0000
Message-ID: <66550.rc313441061@nixpkgs.nixlore.dev>
In-Reply-To: <66550.patch.bad98082abeb@nixpkgs.nixlore.dev>
References: <66550@nixpkgs.nixlore.dev> <66550.patch.bad98082abeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66550#discussion_r313441061
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/quassel/default.nix b/pkgs/applications/networking/irc/quassel/default.nix
> @@ -4,7 +4,7 @@
>  , tag ? "-kf5" # tag added to the package name
>  , static ? false # link statically
>  
> -, stdenv, fetchFromGitHub, cmake, makeWrapper, dconf
> +, stdenv, fetchFromGitHub, cmake, makeWrapper, dconf, wrapQtAppsHook

Because the dependency on Qt is unconditional, it is preferred to import `mkDerivation` and use that below instead of `stdenv.mkDerivation`.
