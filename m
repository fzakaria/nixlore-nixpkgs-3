From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpxsee: 7.9 -> 7.11
Date: Wed, 31 Jul 2019 05:44:37 +0000
Message-ID: <65568.rc309046550@nixpkgs.nixlore.dev>
In-Reply-To: <65568.patch.87b76194266a@nixpkgs.nixlore.dev>
References: <65568@nixpkgs.nixlore.dev> <65568.patch.87b76194266a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65568#discussion_r309046550
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpxsee/default.nix b/pkgs/applications/misc/gpxsee/default.nix
> @@ -1,17 +1,17 @@
> [...]
>      repo = "GPXSee";
>      rev = version;
> -    sha256 = "029l5dhc9nnxiw7p0s4gyfkcqw709z7lz96aq8krs75mfk4fv07k";
> +    sha256 = "1b4ky7m990h3rmam9lb1w6vns1mxd8ri6is3a8qgdl8kd6xcl5d7";
>    };
>  
> -  nativeBuildInputs = [ qmake makeWrapper ];
> +  nativeBuildInputs = [ qmake wrapQtAppsHook ];

This is a qt application and it should be using `mkDerivation` instead of `stdenv.mkDerivation` which will automatically add this as a `nativeBuildInputs`.
