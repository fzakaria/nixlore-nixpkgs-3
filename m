From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Thu, 06 Feb 2020 21:41:45 +0000
Message-ID: <79115.rc376097805@nixpkgs.nixlore.dev>
In-Reply-To: <79115.rc375272386@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev> <79115.rc375272386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#discussion_r376097805
X-GitHub-Login: flokli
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

right, done.
