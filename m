From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ibus-kkc engine support
Date: Sat, 10 Mar 2018 12:11:39 +0000
Message-ID: <34416.rc173620594@nixpkgs.nixlore.dev>
In-Reply-To: <34416.rc173620439@nixpkgs.nixlore.dev>
References: <34416@nixpkgs.nixlore.dev> <34416.rc173620439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34416#discussion_r173620594
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/libkkc-data/default.nix b/pkgs/data/misc/libkkc-data/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchurl, pythonPackages }:
> +
> +let
> +  libkkc_version = "0.3.5";

On another hand you could just use `libkkc` as an argument and use `libkkc.version`. Don't worry about circular dependencies -- `libkkc.version` can be used without instantiating `libkkc` derivation itself.
