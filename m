From: "KaiHa" <KaiHa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lbdb: 0.38 -> 0.44
Date: Mon, 16 Oct 2017 05:40:52 +0000
Message-ID: <30421.rc144758415@nixpkgs.nixlore.dev>
In-Reply-To: <30421.rc144715865@nixpkgs.nixlore.dev>
References: <30421@nixpkgs.nixlore.dev> <30421.rc144715865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30421#discussion_r144758415
X-GitHub-Login: KaiHa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lbdb/default.nix b/pkgs/tools/misc/lbdb/default.nix
> @@ -1,17 +1,39 @@
> -{ stdenv, fetchurl, perl, finger_bsd }:
> +{ stdenv, fetchurl, perl, perlPackages, finger_bsd, makeWrapper
> +, abook ? null
> +, gnupg ? null
> +, goobook ? null
> +, khard ? null

IMHO it doesn't make sense. At least on of them (AFAIK khard) will throw an error if no user configuration is available. But I am open to suggestions.
