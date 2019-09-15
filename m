From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Wacomtablet kcm
Date: Sun, 15 Sep 2019 12:12:23 +0000
Message-ID: <68836.rc324459819@nixpkgs.nixlore.dev>
In-Reply-To: <68836@nixpkgs.nixlore.dev>
References: <68836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68836#discussion_r324459819
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wacomtablet-kcm/default.nix b/pkgs/tools/misc/wacomtablet-kcm/default.nix
> @@ -0,0 +1,32 @@
> +{
> +  stdenv, mkDerivation, fetchurl, extra-cmake-modules, qtx11extras,

You don't actually use stdenv, except for meta. Perhaps expect lib here and use that directly for meta
