From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-nexus: init at 1.1.4, nixos/matrix-nexus: init module
Date: Sun, 13 Dec 2026 00:40:27 +0000
Message-ID: <589765.rc4901494120@nixpkgs.nixlore.dev>
In-Reply-To: <589765.patch.241dfeee1d6a@nixpkgs.nixlore.dev>
References: <589765@nixpkgs.nixlore.dev> <589765.patch.241dfeee1d6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589765#discussion_r4901494120
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213004027.-AsNJdCb_4Nf16YkJQM9UmZUC2i3Pk8ZKOBD1KliJ6U@z>

> diff --git a/pkgs/by-name/ma/matrix-nexus/wrap-pkg-config.nix b/pkgs/by-name/ma/matrix-nexus/wrap-pkg-config.nix
> @@ -0,0 +1,30 @@
> [...]
> +    gtk3
> +    libx11
> +    libxi
> +  ];
> +
> +  installPhase = ''
> +    makeWrapper ${pkg-config-unwrapped}/bin/pkg-config $out/bin/pkg-config \
> +      --prefix PKG_CONFIG_PATH : "$PKG_CONFIG_PATH"

This is broken in the cross-compilation case, should be:
```suggestion
      --prefix PKG_CONFIG_PATH : "$PKG_CONFIG_PATH_${pkg-config.suffixSalt}"
```
I have no idea how well flutter supports cross-comp, so non-blocking.
