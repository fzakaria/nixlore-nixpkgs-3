From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electricsheep: 2.6.8 -> 2.7b33
Date: Mon, 06 Feb 2017 15:51:21 +0000
Message-ID: <22285.rc99614893@nixpkgs.nixlore.dev>
In-Reply-To: <22285.rc99612747@nixpkgs.nixlore.dev>
References: <22285@nixpkgs.nixlore.dev> <22285.rc99612747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22285#discussion_r99614893
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/electricsheep/default.nix b/pkgs/misc/screensavers/electricsheep/default.nix
> @@ -1,22 +1,51 @@
> [...]
> +  '';
> +
> +  configureFlags = [
> +   "CPPFLAGS=-I${pkgs.glee}/include/GL"
> +  ];
> +
> +  preBuild = ''
> +    sed -i 's|/usr|$out|' Makefile

it is working, but i will fix to follow convention.
