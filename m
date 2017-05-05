From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmvg: init at v1.1
Date: Fri, 05 May 2017 13:26:35 +0000
Message-ID: <25480.rc114995178@nixpkgs.nixlore.dev>
In-Reply-To: <25480.rc114994145@nixpkgs.nixlore.dev>
References: <25480@nixpkgs.nixlore.dev> <25480.rc114994145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25480#discussion_r114995178
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmvg/default.nix b/pkgs/applications/science/misc/openmvg/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    "-DOpenMVG_BUILD_EXAMPLES=${if enableExamples then "ON" else "OFF"}"
> +    "-DOpenMVG_BUILD_DOC=${if enableDocs then "ON" else "OFF"}"
> +    "-DCMAKE_CXX_FLAGS=-std=c++11"
> +  ];
> +
> +  configurePhase = ''
> +    cmake ./src -DCMAKE_INSTALL_PREFIX=$out -DCMAKE_BUILD_TYPE=Release $cmakeFlags
> +  '';

Well, your code doesn't create `build` and `cd` to it… I think the current version of `setupHook` for `cmake` doesn't handle `cmakeDir` correctly when using build directory.

You could also try just setting `setSourceRoot='' sourceRoot="$(echo */src/)"; '';` and let `cmake` support in NixPkgs do its job.
