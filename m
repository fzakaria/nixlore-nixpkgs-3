From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sigrok suite: enable for darwin
Date: Thu, 06 Jun 2019 22:43:31 +0000
Message-ID: <62782.rc291399201@nixpkgs.nixlore.dev>
In-Reply-To: <62782.rc291353052@nixpkgs.nixlore.dev>
References: <62782@nixpkgs.nixlore.dev> <62782.rc291353052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62782#discussion_r291399201
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librevisa/default.nix b/pkgs/development/libraries/librevisa/default.nix
> @@ -24,7 +24,6 @@ stdenv.mkDerivation rec {
>      '';
>      homepage = http://www.librevisa.org/;
>      license = licenses.gpl3Plus;
> -    platforms = platforms.linux;

Done. Actually decided to go with `platforms.linux ++ platforms.darwin` in the end because actually _explicitly saying_ `platforms.all` feels like a bit of a lie. Like it's for something that has no platform dependence at all.
