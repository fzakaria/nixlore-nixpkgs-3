From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-orienteering-mapper: init at 0.8.1
Date: Sun, 18 Mar 2018 15:26:11 +0000
Message-ID: <37326.rc175292750@nixpkgs.nixlore.dev>
In-Reply-To: <37326.r104800937@nixpkgs.nixlore.dev>
References: <37326@nixpkgs.nixlore.dev> <37326.r104800937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37326#discussion_r175292750
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/open-orienteering-mapper/default.nix b/pkgs/applications/gis/open-orienteering-mapper/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  name = "OpenOrienteering-Mapper-${version}";
> +  version = "0.8.1";
> +
> +  buildInputs = [ gdal qtbase qttools qtlocation qtsensors clipper zlib proj doxygen cups];
> +
> +  nativeBuildInputs = [ cmake makeWrapper ];
> +
> +  enableParallelBuilding = true;

CMake builds in parallel by default.
