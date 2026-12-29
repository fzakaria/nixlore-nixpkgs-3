From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-delta: init at 0.33.0
Date: Tue, 29 Dec 2026 06:38:30 +0000
Message-ID: <608373.rc5082734895@nixpkgs.nixlore.dev>
In-Reply-To: <608373.rc5077113879@nixpkgs.nixlore.dev>
References: <608373@nixpkgs.nixlore.dev> <608373.rc5077113879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608373#discussion_r5082734895
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-delta/package.nix b/pkgs/by-name/ze/zed-delta/package.nix
> @@ -0,0 +1,207 @@
> [...]
> +    openssl
> +    zlib
> +    alsa-lib
> +  ];
> +  runtimeLibraryPath = lib.makeLibraryPath runtimeLibs;
> +in
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "delta";

Changed `pname` to `zed-delta` in b335578251d3 so it matches the attribute name. Rebuilt and verified install checks, `delta --version`/`--help`, `delta-app --version`, the update script, and `./ci/nixpkgs-vet.sh master`.
