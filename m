From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quake3e: init at 2019-09-09
Date: Tue, 24 Sep 2019 04:47:00 +0000
Message-ID: <69216.rc327425310@nixpkgs.nixlore.dev>
In-Reply-To: <69216.patch.e352c871961e@nixpkgs.nixlore.dev>
References: <69216@nixpkgs.nixlore.dev> <69216.patch.e352c871961e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69216#discussion_r327425310
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quake3/quake3e/default.nix b/pkgs/games/quake3/quake3e/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sha256 = "0i9flw8h87lagdpbci6vgqkriv05p3bidgqb4pwrxls947zwfcw8";
> +  };
> +
> +  buildInputs = [ curl libGL libX11 libXxf86dga alsaLib libXrandr libXxf86vm libXext ];
> +  enableParallelBuilding = true;
> +
> +  postPatch = ''
> +    sed -i -e 's#OpenGLLib = dlopen( dllname#OpenGLLib = dlopen( "${libGL}/lib/libGL.so"#' code/unix/linux_qgl.c

code/client/cl_curl.c tries to load libcurl.so, is there a reason not to patch the loader?
