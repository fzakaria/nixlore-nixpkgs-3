From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vispy: init at 0.6.4
Date: Tue, 04 Feb 2020 20:24:42 +0000
Message-ID: <79235.rc374903272@nixpkgs.nixlore.dev>
In-Reply-To: <79235.patch.5f57e9fcbe9e@nixpkgs.nixlore.dev>
References: <79235@nixpkgs.nixlore.dev> <79235.patch.5f57e9fcbe9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79235#discussion_r374903272
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vispy/default.nix b/pkgs/development/python-modules/vispy/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      src = ./library-paths.patch;
> +      fontconfig = "${fontconfig.lib}/lib/libfontconfig${stdenv.hostPlatform.extensions.sharedLibrary}";
> +      gl = "${libGL.out}/lib/libGL${stdenv.hostPlatform.extensions.sharedLibrary}";
> +    })
> +  ];
> +
> +  buildInputs = [
> +    cython setuptools setuptools_scm setuptools-scm-git-archive pyqt4

aside from pyqt4 the others likely belong in `nativeBuildInputs`. `setuptools` should not be here, unless it's needed at runtime in which case it should be in `propagatedBuildInputs`
