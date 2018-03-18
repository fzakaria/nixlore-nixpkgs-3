From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-orienteering-mapper: init at 0.8.1
Date: Sun, 18 Mar 2018 15:46:06 +0000
Message-ID: <37326.rc175293336@nixpkgs.nixlore.dev>
In-Reply-To: <37326.r104800937@nixpkgs.nixlore.dev>
References: <37326@nixpkgs.nixlore.dev> <37326.r104800937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37326#discussion_r175293336
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/open-orienteering-mapper/default.nix b/pkgs/applications/gis/open-orienteering-mapper/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  cmakeFlags =
> +    # Usually enabled on Darwin
> +    ["-DCMAKE_FIND_FRAMEWORK=never"] ++
> +    # Required by the build to be specified
> +    ["-DPROJ4_ROOT=${proj}"] ++
> +    # FindGDAL is broken and always finds /Library/Framework unless this is
> +    # specified
> +    ["-DGDAL_INCLUDE_DIR=${gdal}/include"] ++

Could you make the darwin specific flags conditional?
