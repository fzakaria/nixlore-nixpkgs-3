From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bazarr
Date: Sun, 10 May 2020 16:49:27 +0000
Message-ID: <87495.rc422669916@nixpkgs.nixlore.dev>
In-Reply-To: <87495.patch.47c0855060db@nixpkgs.nixlore.dev>
References: <87495@nixpkgs.nixlore.dev> <87495.patch.47c0855060db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87495#discussion_r422669916
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bazarr/default.nix b/pkgs/servers/bazarr/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, lib, fetchurl, makeWrapper, python3, python3Packages, ... }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "bazarr";
> +  version = "v0.8.4.3";

Nix version-parsing (for `nix-env -u`) requires the version to start with a number.
