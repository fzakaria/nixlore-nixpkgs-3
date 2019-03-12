From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkg-config: enable check
Date: Tue, 12 Mar 2019 02:02:38 +0000
Message-ID: <56315.rc264496286@nixpkgs.nixlore.dev>
In-Reply-To: <56315.rc259639196@nixpkgs.nixlore.dev>
References: <56315@nixpkgs.nixlore.dev> <56315.rc259639196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56315#discussion_r264496286
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/pkg-config/default.nix b/pkgs/development/tools/misc/pkg-config/default.nix
> @@ -1,9 +1,10 @@
> [...]
> +{ stdenv, fetchurl, libiconv, vanilla ? false }:
>  
>  with stdenv.lib;
>  
>  stdenv.mkDerivation rec {
> -  name = "pkg-config-0.29.2";
> +  name = "pkg-config-${version}";
> +  version = "0.29.2";

Aha, I've mostly been working with python overlays, which have pname, which follows this nice behavior; glad to see it's being more widely adopted in NixPkgs in general :+1: 

I updated this PR to use it, slimmed down the urls to just the canonical release one, and enabled parallel building since it appears to not have concurrency issues.
