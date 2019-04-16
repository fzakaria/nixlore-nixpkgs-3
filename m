From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluej-bin: init at 414
Date: Tue, 16 Apr 2019 16:38:20 +0000
Message-ID: <59718.rc275890610@nixpkgs.nixlore.dev>
In-Reply-To: <59718.patch.c4d895e304c1@nixpkgs.nixlore.dev>
References: <59718@nixpkgs.nixlore.dev> <59718.patch.c4d895e304c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59718#discussion_r275890610
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/bluej-bin/default.nix b/pkgs/applications/editors/bluej-bin/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchurl, makeWrapper, unzip, jetbrains
> +}:
> +let
> +  version = "414";
> +in
> +stdenv.mkDerivation {
> +  name = "bluej-bin-${version}";
> +  src = fetchurl {

The jar file can be fetched directly
http://www.bluej.org/download/files/BlueJ-generic-420.jar
Note it's also possible to build from source, though I'm not sure whether/how the `nixpkgs.buildMaven` functions.
