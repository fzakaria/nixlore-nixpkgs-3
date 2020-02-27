From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-mpv-shim: init at 1.7.12
Date: Thu, 27 Feb 2020 00:57:59 +0000
Message-ID: <77884.rc384857425@nixpkgs.nixlore.dev>
In-Reply-To: <77884.rc383030135@nixpkgs.nixlore.dev>
References: <77884@nixpkgs.nixlore.dev> <77884.rc383030135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77884#discussion_r384857425
X-GitHub-Login: colemickens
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

I finally realized the source of confusion, I had left the metadata at the bottom from the python-plexapi package and hadn't noticed until just a few minutes ago. This is resolved as a result.
