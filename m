From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handbrake: 1.2.2 -> 1.3.0
Date: Sat, 21 Dec 2019 01:21:54 +0000
Message-ID: <76112.rc360619684@nixpkgs.nixlore.dev>
In-Reply-To: <76112.rc360619103@nixpkgs.nixlore.dev>
References: <76112@nixpkgs.nixlore.dev> <76112.rc360619103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76112#discussion_r360619684
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -109,9 +104,12 @@ stdenv.mkDerivation rec {
>      (if stdenv.isDarwin then "--disable-xcode"             else "")
>    ];
>  
> -  # NOTE: 2018-12-27: Check NixOS HandBrake test if changing
> +  # NOTE 1: 2018-12-27: Check NixOS HandBrake test if changing
> +  # NOTE 2: We have to patch libdl in to the ghb linking step because it is

It was fixed in https://github.com/HandBrake/HandBrake/commit/f7bc55eb2cf06759b2cbe339c858d1d6a6b2d831#diff-3bfc7b7ac6e2f746f2fa2173192d96fdR253.
