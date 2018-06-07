From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-linuxbrowser: init at 0.3.1
Date: Thu, 07 Jun 2018 02:03:36 +0000
Message-ID: <41190.rc193608403@nixpkgs.nixlore.dev>
In-Reply-To: <41190.rc193604015@nixpkgs.nixlore.dev>
References: <41190@nixpkgs.nixlore.dev> <41190.rc193604015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41190#discussion_r193608403
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcef/default.nix b/pkgs/development/libraries/libcef/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +in
> +stdenv.mkDerivation rec {
> +  name = "cef-binary-${version}";
> +  # Not very recent but more recent versions have problems:
> +  # https://github.com/bazukas/obs-linuxbrowser/issues/63
> +  version = "3.3325.1750.gaabe4c4";
> +  src = fetchurl {
> +    url = "http://opensource.spotify.com/cefbuilds/cef_binary_${version}_linux64.tar.bz2";

:100:% agree
