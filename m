From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fff: 2.0 -> 2.1
Date: Tue, 05 Feb 2019 17:16:19 +0000
Message-ID: <55249.rc253961968@nixpkgs.nixlore.dev>
In-Reply-To: <55249.rc253731668@nixpkgs.nixlore.dev>
References: <55249@nixpkgs.nixlore.dev> <55249.rc253731668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55249#discussion_r253961968
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fff/default.nix b/pkgs/applications/misc/fff/default.nix
> @@ -1,24 +1,30 @@
> -{ stdenv, fetchFromGitHub, makeWrapper, xdg_utils, file, coreutils }:
> +
> +{ stdenv, fetchFromGitHub, makeWrapper,
> +  bashInteractive, xdg_utils, file, coreutils, w3m, xdotool,
> +  imageDisplaySupport ? true

Yet it includes `xdg_utils` unconditionally. My idea was that if you don't use and test this option you probably don't need to add it for the sake of "just in case". Figuring out that some of these dependencies are optional is not so difficult for the end user, I believe. And then it can be always overridden like `fff.override { xdg_utils = null; w3m = null; xdotool = null; }`.
