From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Quakespasm: init at 0.92.1
Date: Thu, 27 Apr 2017 17:17:59 +0000
Message-ID: <25160.rc113753630@nixpkgs.nixlore.dev>
In-Reply-To: <25160.patch.bbf114cf228b@nixpkgs.nixlore.dev>
References: <25160@nixpkgs.nixlore.dev> <25160.patch.bbf114cf228b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25160#discussion_r113753630
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quakespasm/default.nix b/pkgs/games/quakespasm/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, SDL, fetchurl, gzip, libvorbis, libmad }:
> +stdenv.mkDerivation rec {
> +  name = "quakespasm-${version}";
> +  majorVersion = "0.92";
> +  version = "${majorVersion}.1";
> +  platform = "amd64";

Why do you need to define `platform` here? I think this can be removed as it doesn't do anything (except being an environment variable during the build).
