From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable installing frameworks for qt
Date: Tue, 08 May 2018 21:20:30 +0000
Message-ID: <40187.rc186871567@nixpkgs.nixlore.dev>
In-Reply-To: <40187.patch.c4cac55d6979@nixpkgs.nixlore.dev>
References: <40187@nixpkgs.nixlore.dev> <40187.patch.c4cac55d6979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40187#discussion_r186871567
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.10/default.nix b/pkgs/development/libraries/qt-5/5.10/default.nix
> @@ -37,9 +37,7 @@ let
>    srcs = import ./srcs.nix { inherit fetchurl; inherit mirror; };
>  
>    patches = {
> -    qtbase = [ ./qtbase.patch ] ++
> -      optionals stdenv.isDarwin [ ./qtbase-darwin.patch

Forgot to remove this file?
