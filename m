From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bonzomatic: init at 2018-03-29
Date: Tue, 24 Apr 2018 14:41:36 +0000
Message-ID: <39171.rc183757744@nixpkgs.nixlore.dev>
In-Reply-To: <39171.patch.0ada4b37d772@nixpkgs.nixlore.dev>
References: <39171@nixpkgs.nixlore.dev> <39171.patch.0ada4b37d772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39171#discussion_r183757744
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/bonzomatic/default.nix b/pkgs/applications/editors/bonzomatic/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, makeWrapper, fetchFromGitHub, cmake, alsaLib, mesa_glu, libXcursor, libXinerama, libXrandr, xorgserver }:
> +
> +let
> +  name = "bonzomatic";

By using a recursive attribute set as derivation argument, this is not required. You can see the `rec` keyword.
