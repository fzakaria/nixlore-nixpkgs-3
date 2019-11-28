From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirp: modernize the expression by using buildPythonApplication
Date: Thu, 28 Nov 2019 19:17:32 +0000
Message-ID: <74518.rc351909663@nixpkgs.nixlore.dev>
In-Reply-To: <74518.patch.f9dd4b27f168@nixpkgs.nixlore.dev>
References: <74518@nixpkgs.nixlore.dev> <74518.patch.f9dd4b27f168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74518#discussion_r351909663
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/chirp/default.nix b/pkgs/applications/radio/chirp/default.nix
> @@ -1,31 +1,20 @@
> -{ stdenv, fetchurl, libxml2Python, libxslt, makeWrapper
> -, pyserial, pygtk }:
> -
> -stdenv.mkDerivation rec {
> +{ stdenv
> +, fetchurl
> +, python2

Does it not work with Python 3?
