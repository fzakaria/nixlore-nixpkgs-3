From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotsies: init
Date: Wed, 12 Jul 2017 10:34:03 +0000
Message-ID: <27317.rc126920122@nixpkgs.nixlore.dev>
In-Reply-To: <27317.patch.c2d75b28ec55@nixpkgs.nixlore.dev>
References: <27317@nixpkgs.nixlore.dev> <27317.patch.c2d75b28ec55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27317#discussion_r126920122
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/dotsies/default.nix b/pkgs/data/fonts/dotsies/default.nix
> @@ -0,0 +1,63 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "dotsies";
> +
> +  regular = fetchurl {
> +    name = "dotsies-regular";
> +    url = "http://dotsies.org/Dotsies.ttf";

We need a stable url. Otherwise it will silently break, if the author decides to upload a new version.
Since licensing is unclear ask the author, if it is ok to mirror the files somewhere else (if redistribution is allowed) to make sure they won't change. It would be also ok, if the author provides versions and keep old releases.
