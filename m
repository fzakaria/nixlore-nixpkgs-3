From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] retroarch: 1.8.1 -> 1.8.5
Date: Mon, 16 Mar 2020 23:16:18 +0000
Message-ID: <82633.rc393363054@nixpkgs.nixlore.dev>
In-Reply-To: <82633.patch.a8a0cb147fa3@nixpkgs.nixlore.dev>
References: <82633@nixpkgs.nixlore.dev> <82633.patch.a8a0cb147fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82633#discussion_r393363054
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/retroarch/default.nix b/pkgs/misc/emulators/retroarch/default.nix
> @@ -50,7 +50,7 @@ in stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> -  configureFlags = if stdenv.isLinux then [ "--enable-kms" ] else "";
> +  configureFlags = stdenv.lib.optionals stdenv.isLinux [ "--enable-kms" "--enable-egl" ];

Can you confirm that "egl" isn't detected by default? I thought in the past the configure script could guess it.
