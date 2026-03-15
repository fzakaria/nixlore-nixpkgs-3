From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu: Disable pie if -static-pie/pie is broken
Date: Sun, 15 Mar 2026 16:49:33 +0000
Message-ID: <500039.rc2937001965@nixpkgs.nixlore.dev>
In-Reply-To: <500039.rc2936628560@nixpkgs.nixlore.dev>
References: <500039@nixpkgs.nixlore.dev> <500039.rc2936628560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500039#discussion_r2937001965
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260315164933.DP1i0bI7hkVGt_xXG0E5a4HtgCtj7V5FQLL9-t8UEsg@z>

> diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
> @@ -333,7 +333,9 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optional (!pluginsSupport) "--disable-plugins"
>    ++ lib.optional (!enableBlobs) "--disable-install-blobs"
>    ++ lib.optional userOnly "--disable-system"
> -  ++ lib.optional stdenv.hostPlatform.isStatic "--static";
> +  ++ lib.optional stdenv.hostPlatform.isStatic "--static"
> +  # See: https://github.com/NixOS/nixpkgs/issues/464805
> +  ++ lib.optional (stdenv.hostPlatform.isStatic && stdenv.hostPlatform.isAarch64) "--disable-pie";

I'm ... not sure how to do that. `stdenv.hostPlatform.hasSharedLibraries`? I don't think `enableDefaultPie` is exposed.
