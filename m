From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netgen-mesher: init at version 6.2.2004
Date: Sun, 24 Nov 2019 19:34:57 +0000
Message-ID: <73932.rc349942082@nixpkgs.nixlore.dev>
In-Reply-To: <73932.patch.bcf876e73924@nixpkgs.nixlore.dev>
References: <73932@nixpkgs.nixlore.dev> <73932.patch.bcf876e73924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73932#discussion_r349942082
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/geometry/netgen-mesher/default.nix b/pkgs/applications/science/geometry/netgen-mesher/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildInputs= [python3 pybind11 tcl tk libjpeg ffmpeg zlib mesa libGLU	xorg.libXmu ];
> +
> +preConfigure = ''
> +  cmakeFlagsArray=(
> +  -DUSE_JPEG=ON
> +  -DUSE_MPEG=ON
> +  )
> +'';

You don't have to break out into bash for this - you should just

```
  cmakeFlags = [
    "-DUSE_JPEG=ON"
    "-DUSE_MPEG=ON"
  ];
```
