From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-delta: init at 0.33.0
Date: Mon, 28 Dec 2026 18:00:40 +0000
Message-ID: <608373.rc5077113879@nixpkgs.nixlore.dev>
In-Reply-To: <608373.patch.b335578251d3@nixpkgs.nixlore.dev>
References: <608373@nixpkgs.nixlore.dev> <608373.patch.b335578251d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608373#discussion_r5077113879
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228180040.LJJxdYSY2unt_InHGK5kSTJwj3TiNnRYfosD1e0UO1o@z>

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

Usually this would correspond to the attribute name
