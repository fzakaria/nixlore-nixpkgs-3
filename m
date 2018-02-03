From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AntTweakBar: init at 1.16
Date: Sat, 03 Feb 2018 11:42:23 +0000
Message-ID: <34540.rc165812556@nixpkgs.nixlore.dev>
In-Reply-To: <34540.patch.4a7ae5c6b79b@nixpkgs.nixlore.dev>
References: <34540@nixpkgs.nixlore.dev> <34540.patch.4a7ae5c6b79b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34540#discussion_r165812556
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/AntTweakBar/default.nix b/pkgs/development/libraries/AntTweakBar/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchurl, unzip, xlibs, mesa }:

By the way, in general you can ask for `libX11` and `callPackage` will find it in `xlibs` for you. Top-level `callPackage` is configured to search top-level and `xlibs` (but nowhere else)
