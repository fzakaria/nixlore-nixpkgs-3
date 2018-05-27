From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m32edit and x32edit: init at 3.2
Date: Sun, 27 May 2018 00:47:15 +0000
Message-ID: <40666.rc191061772@nixpkgs.nixlore.dev>
In-Reply-To: <40666.rc190848055@nixpkgs.nixlore.dev>
References: <40666@nixpkgs.nixlore.dev> <40666.rc190848055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40666#discussion_r191061772
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/midas/generic.nix b/pkgs/applications/audio/midas/generic.nix
> @@ -0,0 +1,43 @@
> +{ stdenv, fetchurl, lib, libX11, libXext, alsaLib, freetype, brand, type, version, homepage, sha256, ... }:
> +stdenv.mkDerivation rec {
> +  inherit type;
> +  baseName = "${type}-Edit";

``type`` is also with uppercase, since it's also used in the url and description.
Can I just do ``pname = "${type}-edit";``,or would you suggest I use a string-manipulation function to change the case?
A function for that probably exists in nix, I've see similar things, but I have no idea how to find it.
