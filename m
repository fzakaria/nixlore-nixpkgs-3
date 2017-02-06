From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electricsheep: 2.6.8 -> 2.7b33
Date: Mon, 06 Feb 2017 15:41:44 +0000
Message-ID: <22285.rc99612400@nixpkgs.nixlore.dev>
In-Reply-To: <22285.patch.17d74c491214@nixpkgs.nixlore.dev>
References: <22285@nixpkgs.nixlore.dev> <22285.patch.17d74c491214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22285#discussion_r99612400
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/electricsheep/default.nix b/pkgs/misc/screensavers/electricsheep/default.nix
> @@ -1,22 +1,51 @@
> [...]
> +  src = fetchgit {
> +    inherit rev;
> +    url = "https://github.com/scottdraves/${pname}.git";
> +    sha256 = "1zcn6q0dl0ip85b8b4kisc5lqjb1cs0hpzlx4l5995l6mhq9kxis";
>    };
>  
> -  buildInputs = [pkgconfig expat zlib libpng libjpeg xorg.xlibsWrapper xorg.libXv];
> +  #nativeBuildInputs = [ autoreconfHook ];

Why commented out?
