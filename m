From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dr14_tmeter: init at 1.0.16
Date: Mon, 03 Jul 2017 19:09:34 +0000
Message-ID: <27092.rc125345494@nixpkgs.nixlore.dev>
In-Reply-To: <27092.patch.c6f572639866@nixpkgs.nixlore.dev>
References: <27092@nixpkgs.nixlore.dev> <27092.patch.c6f572639866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27092#discussion_r125345494
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/dr14_tmeter/default.nix b/pkgs/applications/audio/dr14_tmeter/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchFromGitHub, python3Packages, pkgs }:
> +
> +let
> + inherit (python3Packages) buildPythonApplication;
> +in buildPythonApplication rec {

You can just write `python3Packages.buildPythonApplication`.
