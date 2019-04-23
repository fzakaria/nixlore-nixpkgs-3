From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordgrinder: Fix build
Date: Tue, 23 Apr 2019 21:18:07 +0000
Message-ID: <60122.rc277875940@nixpkgs.nixlore.dev>
In-Reply-To: <60122.rc277875562@nixpkgs.nixlore.dev>
References: <60122@nixpkgs.nixlore.dev> <60122.rc277875562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60122#discussion_r277875940
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/wordgrinder/default.nix b/pkgs/applications/office/wordgrinder/default.nix
> @@ -18,6 +18,10 @@ stdenv.mkDerivation rec {
>      "LUA_LIB=${lua52Packages.lua}/lib/liblua.so"
>    ] ++ stdenv.lib.optional stdenv.isLinux "XFT_PACKAGE=--libs=\{-lX11 -lXft\}";

We already have this in `preRebuild`, so no need to duplicate it.
