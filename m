From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: teach about nix's include path
Date: Wed, 13 Nov 2019 18:32:24 +0000
Message-ID: <73345.rc345927259@nixpkgs.nixlore.dev>
In-Reply-To: <73345.rc345922023@nixpkgs.nixlore.dev>
References: <73345@nixpkgs.nixlore.dev> <73345.rc345922023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73345#discussion_r345927259
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/clang-tools/wrapper b/pkgs/development/tools/clang-tools/wrapper
> @@ -0,0 +1,20 @@
> +#!/bin/sh
> +
> +buildcpath() {
> +  local path
> +  while (( $# )); do
> +    case $1 in
> +        -isystem|-I)

I just noticed parsing of `-I` was wrong anyway, since there can be no space in between. Since we only use `-isystem` right now in stdenv, I just simplified the code of the wrapper rather than having a half broken implementation for `-I`. `-Idirafter` is also not used in nixpkgs.
