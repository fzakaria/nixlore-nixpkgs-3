From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minetest: update to 5.1.0 and build on Darwin
Date: Fri, 31 Jan 2020 21:47:17 +0000
Message-ID: <77967.rc373700197@nixpkgs.nixlore.dev>
In-Reply-To: <77967.patch.12984d2791ef@nixpkgs.nixlore.dev>
References: <77967@nixpkgs.nixlore.dev> <77967.patch.12984d2791ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77967#discussion_r373700197
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/irrlicht/mac.nix b/pkgs/development/libraries/irrlicht/mac.nix
> @@ -0,0 +1,50 @@
> +{ stdenv, fetchzip, libGLU, libGL, unzip, fetchFromGitHub, cmake, Cocoa, OpenGL, IOKit }:
> +
> +let
> +  version = "1.8.4";
> +
> +  irrlichtZip = fetchzip {

It would be better to reuse the source from default.nix so the versions can't get out of sync.
