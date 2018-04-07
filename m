From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicati: init at 2.0.3.3
Date: Sat, 07 Apr 2018 16:49:30 +0000
Message-ID: <38533.rc179921674@nixpkgs.nixlore.dev>
In-Reply-To: <38533.rc179905293@nixpkgs.nixlore.dev>
References: <38533@nixpkgs.nixlore.dev> <38533.rc179905293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38533#discussion_r179921674
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/duplicati/default.nix b/pkgs/tools/backup/duplicati/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchurl, mono, sqlite, makeWrapper, unzip }:
> +
> +stdenv.mkDerivation rec {

Default Makefile is using nuget to fetch dependencies, and it seems that it is not possible for a Nix build to fetch things from the internet during the build. I don't know enough about C# builds to know how this could work, so someone with more knowledge on this subject could help (maybe I should create an issue ?)
