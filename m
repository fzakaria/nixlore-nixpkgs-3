From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspace: init at 0.11.1
Date: Mon, 18 Jun 2018 14:23:35 +0000
Message-ID: <42149.rc196096855@nixpkgs.nixlore.dev>
In-Reply-To: <42149.rc196083587@nixpkgs.nixlore.dev>
References: <42149@nixpkgs.nixlore.dev> <42149.rc196083587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42149#discussion_r196096855
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/openspace/default.nix b/pkgs/applications/science/astronomy/openspace/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  
> +  buildInputs = [
> +    makeWrapper cmake
> +    curl boost gdal glew soil
> +    libX11 libXi libXxf86vm libXcursor libXrandr libXinerama
> +  ];
> +
> +  patches = [

The only patch available upstream is `glm.patch`. I could fetch the corresponding commit patch from glm's github repo, but glm is a submodule of openspace, so I can't apply the patch to the openspace source tree. Also, I made this patch by picking a whole file from a specific commit and replacing the several matching files in the source tree, which might not lead to the same result as applying the commit patch.
