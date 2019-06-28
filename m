From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-firmware: enable cross compilation
Date: Fri, 28 Jun 2019 04:57:28 +0000
Message-ID: <63866.rc298452945@nixpkgs.nixlore.dev>
In-Reply-To: <63866.rc298415861@nixpkgs.nixlore.dev>
References: <63866@nixpkgs.nixlore.dev> <63866.rc298415861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63866#discussion_r298452945
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/alsa-firmware/default.nix b/pkgs/os-specific/linux/alsa-firmware/default.nix
> @@ -8,6 +8,19 @@ stdenv.mkDerivation rec {
>      sha256 = "0gfcyj5anckjn030wcxx5v2xk2s219nyf99s9m833275b5wz2piw";
>    };
>  
> +  patches = [ ./cross.patch ];
> +
> +  nativeBuildInputs = [ automake autoconf buildPackages.stdenv.cc ];

That is neat!
