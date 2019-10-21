From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] simp_le: 0.9.0 -> 0.16.0
Date: Mon, 21 Oct 2019 09:47:21 +0000
Message-ID: <71291.rc336926539@nixpkgs.nixlore.dev>
In-Reply-To: <71291.patch.38e84151e04f@nixpkgs.nixlore.dev>
References: <71291@nixpkgs.nixlore.dev> <71291.patch.38e84151e04f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71291#discussion_r336926539
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/certbot/default.nix b/pkgs/tools/admin/certbot/default.nix
> @@ -1,21 +1,44 @@
> -{ stdenv, python3Packages, fetchFromGitHub, dialog }:
> +{ stdenv, python37Packages, fetchFromGitHub, fetchurl, dialog, autoPatchelfHook, nginx }:
>  
> -python3Packages.buildPythonApplication rec {
> +let
> +  pebble_linux_amd64 = stdenv.mkDerivation rec {

Note to self: reuse `pkgs.pebble` here.
