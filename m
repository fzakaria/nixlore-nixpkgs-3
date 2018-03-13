From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspino: fix build
Date: Tue, 13 Mar 2018 21:13:54 +0000
Message-ID: <36933.rc174286437@nixpkgs.nixlore.dev>
In-Reply-To: <36933.patch.29bc0a00a1e3@nixpkgs.nixlore.dev>
References: <36933@nixpkgs.nixlore.dev> <36933.patch.29bc0a00a1e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36933#discussion_r174286437
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/aspino/default.nix b/pkgs/applications/science/logic/aspino/default.nix
> @@ -1,34 +1,48 @@
> -{ stdenv, fetchFromGitHub, zlib, boost, glucose }:
> +{ stdenv, fetchurl, fetchFromGitHub, zlib, boost, glucose }:
> +
> +let
> +  glucose' = glucose.overrideAttrs (_: {
> +    src = fetchurl {
> +      url = "http://www.labri.fr/perso/lsimon/downloads/softwares/glucose-syrup.tgz";

I copied this URL from the last `glucose` bump, however a versioned URL is preferable
