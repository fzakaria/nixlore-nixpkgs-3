From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lc0: init at 0.18.0-rc1
Date: Sat, 29 Sep 2018 01:54:47 +0000
Message-ID: <47392.rc221411672@nixpkgs.nixlore.dev>
In-Reply-To: <47392.patch.83b1e4dbc628@nixpkgs.nixlore.dev>
References: <47392@nixpkgs.nixlore.dev> <47392.patch.83b1e4dbc628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47392#discussion_r221411672
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/lc0/default.nix b/pkgs/games/lc0/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    "-Dopencl=true"
> +    "-Dopencl_libdirs=${ocl-icd}/lib"
> +    "-Dopencl_include=${opencl-headers}/include"
> +  ];
> +
> +  doCheck = gtest != null;
> +  checkPhase = ''
> +    for test in /build/source/build/*_test

Shouldn't use an absolute path. I think you can use sourceRoot.
