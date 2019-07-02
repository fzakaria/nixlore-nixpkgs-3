From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Tue, 02 Jul 2019 09:01:12 +0000
Message-ID: <61312.rc299376691@nixpkgs.nixlore.dev>
In-Reply-To: <61312.patch.fe0bfb3fec22@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.patch.fe0bfb3fec22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r299376691
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/tsm-client/default.nix b/pkgs/tools/backup/tsm-client/default.nix
> @@ -0,0 +1,169 @@
> +{ lib
> +, stdenv
> +, autoPatchelfHook
> +, buildEnv
> +, fetchurl
> +, gnutar

I believe this would be unnecessary if you would depend on `stdenv` instead of `stdenv.cc.cc` later. This way, you make sure to use the tar package from `stdenv`. So, unless you need a tar feature, that only `gnutar` has, this would be more general.

I am not sure about the impact on `autoPatchelfHook`, though...
