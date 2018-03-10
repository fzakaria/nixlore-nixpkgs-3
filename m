From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ibus-kkc engine support
Date: Sat, 10 Mar 2018 12:05:16 +0000
Message-ID: <34416.rc173620439@nixpkgs.nixlore.dev>
In-Reply-To: <34416.patch.8a094b344fc5@nixpkgs.nixlore.dev>
References: <34416@nixpkgs.nixlore.dev> <34416.patch.8a094b344fc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34416#discussion_r173620439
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

Given that you need to keep those versions synchronized with `libkkc` and it's the only user why not move this directly into `libkkc` instead?
