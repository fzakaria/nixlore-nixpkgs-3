From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Add --disable-pie if isStatic && isAarch64
Date: Sun, 15 Mar 2026 11:38:01 +0000
Message-ID: <500039.rc2936628560@nixpkgs.nixlore.dev>
In-Reply-To: <500039.patch.ce330a1a9556@nixpkgs.nixlore.dev>
References: <500039@nixpkgs.nixlore.dev> <500039.patch.ce330a1a9556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500039#discussion_r2936628560
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260315113801.pRzP4lqtiXZjsigiVfZQPrHCK1duBELsYa1VTW1XSGI@z>

> diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
> @@ -333,7 +333,9 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optional (!pluginsSupport) "--disable-plugins"
>    ++ lib.optional (!enableBlobs) "--disable-install-blobs"
>    ++ lib.optional userOnly "--disable-system"
> -  ++ lib.optional stdenv.hostPlatform.isStatic "--static";
> +  ++ lib.optional stdenv.hostPlatform.isStatic "--static"
> +  # See: https://github.com/NixOS/nixpkgs/issues/464805
> +  ++ lib.optional (stdenv.hostPlatform.isStatic && stdenv.hostPlatform.isAarch64) "--disable-pie";

We could just always do this, which would mean pie is enabled or not based on our usual hardening flags mechanism, which already has an exception for aarch64.  I think that's nicer?
