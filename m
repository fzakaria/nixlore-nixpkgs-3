From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-mpv-shim: init at 1.7.12
Date: Wed, 26 Feb 2020 23:06:33 +0000
Message-ID: <77884.rc384822193@nixpkgs.nixlore.dev>
In-Reply-To: <77884.rc383984034@nixpkgs.nixlore.dev>
References: <77884@nixpkgs.nixlore.dev> <77884.rc383984034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77884#discussion_r384822193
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
> +  version = "unstable-2020-02-19";

Updated per your suggestion. Pushed. `nix-review pr 77884` passes now.

Question -- I understand why nix review tested the python36 review, but why does it look like yours try to build plex-mpv-shim with python36 whereas I was using plex-mpv-shim happily (aka, it wasn't building with python36 on my machine).
