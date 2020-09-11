From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.autoload: init
Date: Fri, 11 Sep 2020 12:16:40 +0000
Message-ID: <87981.rc487005433@nixpkgs.nixlore.dev>
In-Reply-To: <87981.patch.59e1c160302c@nixpkgs.nixlore.dev>
References: <87981@nixpkgs.nixlore.dev> <87981.patch.59e1c160302c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87981#discussion_r487005433
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/autoload.nix b/pkgs/applications/video/mpv/scripts/autoload.nix
> @@ -0,0 +1,20 @@
> +{ stdenv, fetchurl, mpv-unwrapped, lib }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "mpv-autoload";
> +  version = mpv-unwrapped.version;
> +  src = "${mpv-unwrapped.src.outPath}/TOOLS/lua/autoload.lua";

Technically you don't need that anymore. You can use this value directly in `installPhase`.
