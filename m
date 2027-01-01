From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Disable pie if -static-pie/pie is broken
Date: Fri, 01 Jan 2027 06:13:05 +0000
Message-ID: <500039.rc5115020405@nixpkgs.nixlore.dev>
In-Reply-To: <500039.rc2936628560@nixpkgs.nixlore.dev>
References: <500039@nixpkgs.nixlore.dev> <500039.rc2936628560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500039#discussion_r5115020405
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101061305.ulZuFPQOoOBr4CwKfEcfpxL75LYAHOibC6Tb6XWF8ws@z>

> diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
> @@ -333,7 +333,9 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optional (!pluginsSupport) "--disable-plugins"
>    ++ lib.optional (!enableBlobs) "--disable-install-blobs"
>    ++ lib.optional userOnly "--disable-system"
> -  ++ lib.optional stdenv.hostPlatform.isStatic "--static";
> +  ++ lib.optional stdenv.hostPlatform.isStatic "--static"
> +  # See: https://github.com/NixOS/nixpkgs/issues/464805
> +  ++ lib.optional (stdenv.hostPlatform.isStatic && stdenv.hostPlatform.isAarch64) "--disable-pie";

... it is gone, that's why i couldn't find it https://github.com/NixOS/nixpkgs/pull/442510
