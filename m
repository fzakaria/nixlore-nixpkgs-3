From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m32edit and x32edit: init at 3.2
Date: Fri, 25 May 2018 10:03:00 +0000
Message-ID: <40666.rc190848055@nixpkgs.nixlore.dev>
In-Reply-To: <40666.patch.468f82098378@nixpkgs.nixlore.dev>
References: <40666@nixpkgs.nixlore.dev> <40666.patch.468f82098378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40666#discussion_r190848055
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/midas/generic.nix b/pkgs/applications/audio/midas/generic.nix
> @@ -0,0 +1,43 @@
> +{ stdenv, fetchurl, lib, libX11, libXext, alsaLib, freetype, brand, type, version, homepage, sha256, ... }:
> +stdenv.mkDerivation rec {
> +  inherit type;
> +  baseName = "${type}-Edit";

By convention, could you call this attribute `pname`. 
Moreover, the name of a package should not contain any uppercase letters.
