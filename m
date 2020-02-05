From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Wed, 05 Feb 2020 14:03:50 +0000
Message-ID: <79115.rc375272386@nixpkgs.nixlore.dev>
In-Reply-To: <79115.patch.94b2596540cd@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev> <79115.patch.94b2596540cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#discussion_r375272386
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -290,40 +247,24 @@ stdenv.mkDerivation (rec {
> [...]
>      "MOZILLA_OFFICIAL=1"
>      "BUILD_OFFICIAL=1"
>    ]
>    ++ extraMakeFlags;
>  
> -  RUSTFLAGS = if (lib.versionAtLeast ffversion "67"/*somewhere betwween ESRs*/)
> -    then null else "--cap-lints warn";
> +  RUSTFLAGS = null;

I think we can remove this line entirely
