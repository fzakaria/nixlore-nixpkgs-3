From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [WIP] plasma5: 5.17.5 -> 5.18.5
Date: Tue, 07 Apr 2020 18:36:10 +0000
Message-ID: <84542.rc405028017@nixpkgs.nixlore.dev>
In-Reply-To: <84542.rc404511662@nixpkgs.nixlore.dev>
References: <84542@nixpkgs.nixlore.dev> <84542.rc404511662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84542#discussion_r405028017
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.14/default.nix b/pkgs/development/libraries/qt-5/5.14/default.nix
> @@ -0,0 +1,174 @@
> [...]
> +  stdenvActual = if stdenv.cc.isClang then llvmPackages_5.stdenv else stdenv;
> +
> +  mirror = "https://download.qt.io";
> +  srcs = import ./srcs.nix { inherit fetchurl; inherit mirror; } // {
> +    # Community port of the now unmaintained upstream qtwebkit.
> +    qtwebkit = {
> +      src = fetchFromGitHub {
> +        owner = "annulen";

This is not relevant to this PR anymore since I decided to keep the Qt update out of it.
