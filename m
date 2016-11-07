From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dunst: add svg-support patch
Date: Mon, 07 Nov 2016 06:08:00 +0000
Message-ID: <20210.rc86717418@nixpkgs.nixlore.dev>
In-Reply-To: <20210.patch.a4349383327a@nixpkgs.nixlore.dev>
References: <20210@nixpkgs.nixlore.dev> <20210.patch.a4349383327a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20210#discussion_r86717418
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dunst/default.nix b/pkgs/applications/misc/dunst/default.nix
> @@ -15,11 +16,13 @@ stdenv.mkDerivation rec {
>      sha256 = "102s0rkcdz22hnacsi3dhm7kj3lsw9gnikmh3a7wk862nkvvwjmk";
>    };
>  
> +  patches = [ ./support-svg.patch ];

Please use `fetchpatch` to download the patch from https://github.com/knopwob/dunst/commit/63b11141185d1d07a6d12212257a543e182d250a.patch instead of copying it into nixpkgs.
