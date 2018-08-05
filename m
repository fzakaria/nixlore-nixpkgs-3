From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmdk: init at 1.4.1
Date: Sun, 05 Aug 2018 18:33:59 +0000
Message-ID: <44485.rc207744980@nixpkgs.nixlore.dev>
In-Reply-To: <44485.patch.95c81c4ebe22@nixpkgs.nixlore.dev>
References: <44485@nixpkgs.nixlore.dev> <44485.patch.95c81c4ebe22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44485#discussion_r207744980
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pmdk/default.nix b/pkgs/development/libraries/pmdk/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitHub, pkgconfig, autoconf, automake, doxygen, graphviz, pandoc
> +}:
> +
> +stdenv.mkDerivation rec {
> +       name="pmdk-1.4.1";

If you declare the version separately like `version = "1.4.1"` you can use it for the revision in `fetchFromGitHub` like `rev = version` and of course in `name` like `name ="pmdk-${version}`".
