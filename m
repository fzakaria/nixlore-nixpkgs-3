From: "SaltedFishesNG" <SaltedFishesNG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Fri, 06 Feb 2026 05:16:34 +0000
Message-ID: <487497.rc2772332889@nixpkgs.nixlore.dev>
In-Reply-To: <487497.rc2772326553@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev> <487497.rc2772326553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#discussion_r2772332889
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260206051634.9OxV53m9EvI1zRrvJN2I902PujemuDzI8EOcnsMl94Y@z>

> diff --git a/pkgs/by-name/cr/cryptsetup/package.nix b/pkgs/by-name/cr/cryptsetup/package.nix
> @@ -90,6 +114,13 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    enableParallelBuilding = true;
>  
> +  # We need to make sure this is in RUNPATH so cryptsetup can
> +  # can dlopen() the token libraries
> +  postFixup = lib.optionals withLuks2ExternalTokens ''
> +    patchelf --add-rpath "${systemd}/lib/cryptsetup" $out/lib/libcryptsetup.so

~~My code testing repository and the nikpkgs repository are not the same. When copying the code, the diff was included.~~
qwq
