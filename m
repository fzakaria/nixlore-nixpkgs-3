From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-mpv-shim: init at 1.7.12
Date: Sun, 23 Feb 2020 19:08:15 +0000
Message-ID: <77884.rc383030135@nixpkgs.nixlore.dev>
In-Reply-To: <77884@nixpkgs.nixlore.dev>
References: <77884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77884#discussion_r383030135
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpv-jsonipc/default.nix b/pkgs/development/python-modules/mpv-jsonipc/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, requests
> +, tqdm, websocket_client, pytest, pillow, mock, isPy27 }:
> +
> +buildPythonPackage rec {
> +  pname = "mpv-jsonipc";
> +  version = "unstable-2020-02-01";

Please explain why https://github.com/pkkid/python-plexapi/releases/tag/3.2.0 isn't new enough. You may want to request upstream to release a new version...
