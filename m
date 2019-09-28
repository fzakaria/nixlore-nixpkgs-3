From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quassel: Fix use of `mkDerivation`
Date: Sat, 28 Sep 2019 18:53:02 +0000
Message-ID: <67746.rc329322299@nixpkgs.nixlore.dev>
In-Reply-To: <67746.patch.c52b5b8a5d33@nixpkgs.nixlore.dev>
References: <67746@nixpkgs.nixlore.dev> <67746.patch.c52b5b8a5d33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67746#discussion_r329322299
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/quassel/default.nix b/pkgs/applications/networking/irc/quassel/default.nix
> @@ -31,7 +32,7 @@ assert !buildClient -> !withKDE; # KDE is used by the client only
>  let
>    edf = flag: feature: [("-D" + feature + (if flag then "=ON" else "=OFF"))];
>  
> -in with stdenv; mkDerivation rec {
> +in (if daemon && !monolithic then stdenv.mkDerivation else mkDerivation) rec {

This condition should probably be `if !buildClient then stdenv.mkDerivation else mkDerivation`.
