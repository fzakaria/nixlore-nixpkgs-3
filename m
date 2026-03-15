From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Disable pie if -static-pie/pie is broken
Date: Sun, 15 Mar 2026 12:22:33 +0000
Message-ID: <500039.rc2936672642@nixpkgs.nixlore.dev>
In-Reply-To: <500039.rc2936628560@nixpkgs.nixlore.dev>
References: <500039@nixpkgs.nixlore.dev> <500039.rc2936628560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500039#discussion_r2936672642
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260315122233.AKv4OlL8HdlVNu5qa_SI_TLW8zp-P5BV4gpP9q3MXMA@z>

> diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
> @@ -333,7 +333,9 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optional (!pluginsSupport) "--disable-plugins"
>    ++ lib.optional (!enableBlobs) "--disable-install-blobs"
>    ++ lib.optional userOnly "--disable-system"
> -  ++ lib.optional stdenv.hostPlatform.isStatic "--static";
> +  ++ lib.optional stdenv.hostPlatform.isStatic "--static"
> +  # See: https://github.com/NixOS/nixpkgs/issues/464805
> +  ++ lib.optional (stdenv.hostPlatform.isStatic && stdenv.hostPlatform.isAarch64) "--disable-pie";

Unfortunately AFAICT `--disable-pie` makes the build explicitly pass `-fno-pie` and `-no-pie`. https://gitlab.com/qemu-project/qemu/-/blob/v10.2.1/meson.build?ref_type=tags#L462-482
