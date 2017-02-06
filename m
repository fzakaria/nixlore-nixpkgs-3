From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electricsheep: 2.6.8 -> 2.7b33
Date: Mon, 06 Feb 2017 15:50:21 +0000
Message-ID: <22285.rc99614647@nixpkgs.nixlore.dev>
In-Reply-To: <22285.rc99612559@nixpkgs.nixlore.dev>
References: <22285@nixpkgs.nixlore.dev> <22285.rc99612559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22285#discussion_r99614647
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/glee/default.nix b/pkgs/tools/graphics/glee/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildInputs = with pkgs; [ mesa xorg.libX11 ];
> +
> +  configureScript = ''
> +    cmake
> +  '';
> +
> +  preInstall = ''
> +    sed -i 's/readme/Readme/' cmake_install.cmake

it looks for a file named "readme" and breaks if it cannot find it, so i change the filename it looks for to make it work.
