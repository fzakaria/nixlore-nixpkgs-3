From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colmap: init at 3.5
Date: Fri, 30 Aug 2019 12:21:11 +0000
Message-ID: <67759.rc319486520@nixpkgs.nixlore.dev>
In-Reply-To: <67759.patch.f33a122a18f9@nixpkgs.nixlore.dev>
References: <67759@nixpkgs.nixlore.dev> <67759.patch.f33a122a18f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67759#discussion_r319486520
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/colmap/default.nix b/pkgs/applications/science/misc/colmap/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +                  glog libGLU glew
> +		  qt5.qtbase ] ++
> +		  lib.optionals cudaSupport [ cudatoolkit ];
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with stdenv.lib; {
> +    description = "COLMAP is a general-purpose Structure-from-Motion (SfM) and Multi-View Stereo (MVS) pipeline with a graphical and command-line interface.";

descriptions should be kept to one line. If necessary you can also add a long description
