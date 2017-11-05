From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrb: init at 0.5.1
Date: Sun, 05 Nov 2017 15:27:31 +0000
Message-ID: <30688.rc148960432@nixpkgs.nixlore.dev>
In-Reply-To: <30688.rc148875071@nixpkgs.nixlore.dev>
References: <30688@nixpkgs.nixlore.dev> <30688.rc148875071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30688#discussion_r148960432
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vrb/default.nix b/pkgs/development/libraries/vrb/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "vrb-${version}";
> +  version = "0.5.1";
> +
> +  src = fetchurl {
> +    url = "http://vrb.sourceforge.net/download/${name}.tar.bz2";

VRB doesn't host files under https://sourceforge.net/projects/vrb/files/, but only through its sourceforge-hosted website (http://vrb.sourceforge.net/). I couldn't find a way to get these files using a mirror like http://downloads.sourceforge.net/, so I presume it is not possible to use `mirror://sourceforge`.
