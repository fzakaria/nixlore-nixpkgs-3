From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspino: fix build
Date: Sat, 17 Mar 2018 12:01:39 +0000
Message-ID: <36933.rc175256065@nixpkgs.nixlore.dev>
In-Reply-To: <36933.rc175255994@nixpkgs.nixlore.dev>
References: <36933@nixpkgs.nixlore.dev> <36933.rc175255994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36933#discussion_r175256065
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

ahh, you're absolutely right, will fix this.

> It's unfortunate that upstream did not manage to use versioned tarballs, but there's nothing we can do about that.

this is one of the reasons why I added myself as maintainer as well, so in case of any breackage in the future I can help out :)
