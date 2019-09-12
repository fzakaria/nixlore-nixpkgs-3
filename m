From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] classicube: init at 1.0.7
Date: Thu, 12 Sep 2019 00:36:34 +0000
Message-ID: <67569.rc323515420@nixpkgs.nixlore.dev>
In-Reply-To: <67569.rc323510477@nixpkgs.nixlore.dev>
References: <67569@nixpkgs.nixlore.dev> <67569.rc323510477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67569#discussion_r323515420
X-GitHub-Login: kira-bruneau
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

Hmm, actually looking into the source code it looks like it reads the path from `/proc/self/exe` rather than `argv[0]`. I tested it with a sample script and the `exec -a` workaround doesn't seem to work.
