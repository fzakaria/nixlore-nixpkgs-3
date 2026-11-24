From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgbackrest: 2.58.0 -> 2.60.2
Date: Tue, 24 Nov 2026 09:17:34 +0000
Message-ID: <589381.rc4677821281@nixpkgs.nixlore.dev>
In-Reply-To: <589381.patch.961da838dd87@nixpkgs.nixlore.dev>
References: <589381@nixpkgs.nixlore.dev> <589381.patch.961da838dd87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589381#discussion_r4677821281
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124091734.GU32hOpLL1NpCuHB52oG8cE50QRkTq5Lb-op--0t0Fc@z>

> diff --git a/pkgs/by-name/pg/pgbackrest/package.nix b/pkgs/by-name/pg/pgbackrest/package.nix
> @@ -13,29 +13,43 @@
> [...]
> +  # The source tree ships a top-level build/ directory; with meson's default
> +  # build directory (source/build) meson 1.12 mis-resolves ../../.. paths in
> +  # depend_files, so keep the build directory outside the source tree.
> +  mesonBuildDir = "../build";
> +
> +  # build/build.py is executed directly by meson custom commands and starts
> +  # with #!/usr/bin/env python3; the Linux sandbox has no /usr/bin/env, so
> +  # rewrite the shebang to the build-time python3.

This comment is redundant. It explains exactly what `patchShebangs` does.


```suggestion
```
