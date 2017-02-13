From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epic5: init at 2.0.1
Date: Mon, 13 Feb 2017 01:33:54 +0000
Message-ID: <22728.rc100712556@nixpkgs.nixlore.dev>
In-Reply-To: <22728.patch.1b01e8113fc9@nixpkgs.nixlore.dev>
References: <22728@nixpkgs.nixlore.dev> <22728.patch.1b01e8113fc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22728#discussion_r100712556
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/epic5/default.nix b/pkgs/applications/networking/irc/epic5/default.nix
> @@ -0,0 +1,28 @@
> +{stdenv, fetchurl, pkgs }:
> +
> +stdenv.mkDerivation rec {
> +  name = "epic5";

The name has to include the version like:

    name = "epic5-${version}";
