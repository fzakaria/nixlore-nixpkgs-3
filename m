From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update biblesync+sword
Date: Wed, 08 Apr 2020 14:41:01 +0000
Message-ID: <84631.rc405577078@nixpkgs.nixlore.dev>
In-Reply-To: <84631.rc404992645@nixpkgs.nixlore.dev>
References: <84631@nixpkgs.nixlore.dev> <84631.rc404992645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84631#discussion_r405577078
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sword/default.nix b/pkgs/development/libraries/sword/default.nix
> @@ -1,13 +1,14 @@
>  { stdenv, fetchurl, pkgconfig, icu, clucene_core, curl }:
>  
> +with stdenv.lib;

During the testing phases, I always use some functions from `stdenv.lib`, from string substitution to `fakeSha256`, and I don't see a reason why it can't be put in a broader context.
