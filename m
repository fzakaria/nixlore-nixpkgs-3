From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klayout: init at 0.26.2
Date: Sun, 24 Nov 2019 03:45:19 +0000
Message-ID: <73941.rc349901520@nixpkgs.nixlore.dev>
In-Reply-To: <73941.patch.2f0824d7823c@nixpkgs.nixlore.dev>
References: <73941@nixpkgs.nixlore.dev> <73941.patch.2f0824d7823c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73941#discussion_r349901520
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/klayout/default.nix b/pkgs/applications/misc/klayout/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    qttools
> +    qtxmlpatterns
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    mkdir -p $out/lib
> +    ./build.sh -qt5 -prefix $out/lib -j$NIX_BUILD_CORES

it looks like he uses qmake, I would just see what flags you need to set, and use the qmake buildchain
