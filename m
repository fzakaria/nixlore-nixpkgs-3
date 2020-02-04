From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vispy: init at 0.6.4
Date: Tue, 04 Feb 2020 21:12:06 +0000
Message-ID: <79235.rc374925275@nixpkgs.nixlore.dev>
In-Reply-To: <79235.rc374903272@nixpkgs.nixlore.dev>
References: <79235@nixpkgs.nixlore.dev> <79235.rc374903272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79235#discussion_r374925275
X-GitHub-Login: goertzenator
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

updated as requested, `setuptools` and `pyqt4` removed (`pyqt4` was part of a failed effort to make tests work.)
