From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshot-qt: 2.1.0 -> 2.2.0
Date: Thu, 30 Mar 2017 01:51:06 +0000
Message-ID: <22710.rc108826246@nixpkgs.nixlore.dev>
In-Reply-To: <22710.patch.fdd654a7a9fa@nixpkgs.nixlore.dev>
References: <22710@nixpkgs.nixlore.dev> <22710.patch.fdd654a7a9fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22710#discussion_r108826246
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/openshot-qt/default.nix b/pkgs/applications/video/openshot-qt/default.nix
> @@ -1,26 +1,28 @@
> [...]
>    };
>  
> -  buildInputs = [doxygen python3Packages.python makeWrapper ffmpeg];
> +  nativeBuildInputs =
> +  [ doxygen ];
> +  
> +  buildInputs =
> +  [ python3Packages.python ffmpeg qtbase qtmultimedia makeQtWrapper ];

makeQtWrapper should be in ```nativeBuildInputs```.
