From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] midisheetmusic: init at 2.6
Date: Tue, 09 Oct 2018 08:43:02 +0000
Message-ID: <47978.rc223608019@nixpkgs.nixlore.dev>
In-Reply-To: <47978.patch.0b13e8a34132@nixpkgs.nixlore.dev>
References: <47978@nixpkgs.nixlore.dev> <47978.patch.0b13e8a34132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47978#discussion_r223608019
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/midisheetmusic/default.nix b/pkgs/applications/audio/midisheetmusic/default.nix
> @@ -0,0 +1,60 @@
> +{ stdenv, fetchurl
> +, mono, dotnetPackages, makeWrapper
> +, gtk2, cups, timidity }:
> +
> +let
> +  version = "2.6";
> +in stdenv.mkDerivation {
> +  name = "midisheetmusic";

Dang, I just noticed version is not part of name, that should be fixed.
