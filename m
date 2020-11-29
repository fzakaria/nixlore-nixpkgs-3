From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] classicube: init at 1.0.7
Date: Sun, 29 Nov 2020 04:41:19 +0000
Message-ID: <67569.rc532154626@nixpkgs.nixlore.dev>
In-Reply-To: <67569.rc323510477@nixpkgs.nixlore.dev>
References: <67569@nixpkgs.nixlore.dev> <67569.rc323510477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67569#discussion_r532154626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/classicube/default.nix b/pkgs/games/classicube/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    mkdir -p $out/bin
> +    cp ClassiCube $out/bin/.ClassiCube
> +    echo "#!${bash}/bin/bash
> +      mkdir -p ~/.ClassiCube
> +      rm -f ~/.ClassiCube/ClassiCubeBin
> +      cp $out/bin/.ClassiCube ~/.ClassiCube/ClassiCubeBin
> +      ~/.ClassiCube/ClassiCubeBin
> +      rm -f ~/.ClassiCube/ClassiCubeBin" > $out/bin/ClassiCube

Can you please patch it? This is a not very great workaround.
