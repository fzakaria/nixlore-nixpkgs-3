From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gargoyle: init at 2017-03-12
Date: Sun, 19 Mar 2017 22:40:16 +0000
Message-ID: <24032.rc106821252@nixpkgs.nixlore.dev>
In-Reply-To: <24032.rc106814495@nixpkgs.nixlore.dev>
References: <24032@nixpkgs.nixlore.dev> <24032.rc106814495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24032#discussion_r106821252
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gargoyle/default.nix b/pkgs/games/gargoyle/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  '';
> +
> +  buildPhase = "jam -j$NIX_BUILD_CORES";
> +
> +  installPhase = if stdenv.isDarwin then (builtins.readFile ./darwin.sh) else ''
> +    jam -j$NIX_BUILD_CORES install
> +    mkdir -p "$out/bin"
> +    ln -s ../libexec/gargoyle/gargoyle "$out/bin"

Oops, lost it during refactoring. Fixed by moving environment variable setting from `preBuild` back to `buildPhase` and `installPhase`.
