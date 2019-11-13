From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: teach about nix's include path
Date: Wed, 13 Nov 2019 18:21:20 +0000
Message-ID: <73345.rc345922023@nixpkgs.nixlore.dev>
In-Reply-To: <73345.patch.a10ef1aa4fe6@nixpkgs.nixlore.dev>
References: <73345@nixpkgs.nixlore.dev> <73345.patch.a10ef1aa4fe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73345#discussion_r345922023
X-GitHub-Login: matthewbauer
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

idirafter could also be used.
