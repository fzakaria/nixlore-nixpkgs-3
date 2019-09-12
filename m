From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] classicube: init at 1.0.7
Date: Thu, 12 Sep 2019 00:10:23 +0000
Message-ID: <67569.rc323510477@nixpkgs.nixlore.dev>
In-Reply-To: <67569.patch.6530842e5612@nixpkgs.nixlore.dev>
References: <67569@nixpkgs.nixlore.dev> <67569.patch.6530842e5612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67569#discussion_r323510477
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

I ran into the same situation when packaging clonehero: https://github.com/MetaDark/nixpkgs/blob/589715d52395ebb2c2c7813733649bb37b593f14/pkgs/games/clonehero/default.nix#L92-L93.

I discovered that you can fake `argv[0]` so that the binary thinks it was launched from another location. That way you don't need to copy the binary.

I would also recommend following the XDG Base Directory Specification rather storing files directly in the user's home directory: https://specifications.freedesktop.org/basedir-spec/basedir-spec-latest.html.
