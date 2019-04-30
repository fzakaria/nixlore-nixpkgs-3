From: "cybre-finn" <cybre-finn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluej-bin: init at 414
Date: Tue, 30 Apr 2019 10:56:13 +0000
Message-ID: <59718.rc279704284@nixpkgs.nixlore.dev>
In-Reply-To: <59718.rc275890610@nixpkgs.nixlore.dev>
References: <59718@nixpkgs.nixlore.dev> <59718.rc275890610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59718#discussion_r279704284
X-GitHub-Login: cybre-finn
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

I have no idea. It's just another binary inside this package afaik; I found no makefile or something else that delivers this debian package. It's also not from the debian repositories, but from their website.
