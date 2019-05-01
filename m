From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pplatex- tex error pretty printer
Date: Wed, 01 May 2019 21:04:16 +0000
Message-ID: <60666.rc280215882@nixpkgs.nixlore.dev>
In-Reply-To: <60666.patch.53a6cabf33dd@nixpkgs.nixlore.dev>
References: <60666@nixpkgs.nixlore.dev> <60666.patch.53a6cabf33dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60666#discussion_r280215882
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/pplatex/default.nix b/pkgs/tools/typesetting/tex/pplatex/default.nix
> @@ -0,0 +1,40 @@
> +with
> +  import <nixpkgs> {}
> +;

Instead of these three lines, use:
```
{ cmake, stdenv, pkgconfig, pcre, texlive, fetchFromGitHub }:
```
And then add a line for you package in `pkgs/top-level/all-packages.nix` like:
```
pplatex = callPackage ../tools/typesetting/tex/pplatex {};
```
To test you package, run `nix-build /path/to/nixpkgs/clone -A pplatex`.
