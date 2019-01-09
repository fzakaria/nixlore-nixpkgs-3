From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fix libgio segfaults
Date: Wed, 09 Jan 2019 22:57:36 +0000
Message-ID: <53714.rc246578432@nixpkgs.nixlore.dev>
In-Reply-To: <53714.rc246576490@nixpkgs.nixlore.dev>
References: <53714@nixpkgs.nixlore.dev> <53714.rc246576490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53714#discussion_r246578432
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
> @@ -70,6 +70,11 @@ stdenv.mkDerivation rec {
>          url = https://gitlab.gnome.org/GNOME/glib/commit/85c4031696add9797e2334ced20678edcd96c869.patch;
>          sha256 = "1hmyvhx89wip2a26gk1rvd87k0pjfia51s0ysybjyzf5f1pzw877";
>        })
> +      # https://gitlab.gnome.org/GNOME/glib/issues/1645
> +      (fetchpatch {
> +        url = https://gitlab.gnome.org/GNOME/glib/commit/e695ca9f310c393d8f39694f77471dbcb06daa9e.diff;

Ah, I just hit the `plain diff` button. Not sure if it's worth the ofborg cycles though tbh :laughing:
