From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Fri, 06 Feb 2026 05:13:37 +0000
Message-ID: <487497.rc2772326553@nixpkgs.nixlore.dev>
In-Reply-To: <487497.patch.17cc9898e82b@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev> <487497.patch.17cc9898e82b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#discussion_r2772326553
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260206051337.g8kqzynPx4jUtPp3bdz6nLXZHW9QJWUwdXou78RSekI@z>

> diff --git a/pkgs/by-name/cr/cryptsetup/package.nix b/pkgs/by-name/cr/cryptsetup/package.nix
> @@ -90,6 +114,13 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    enableParallelBuilding = true;
>  
> +  # We need to make sure this is in RUNPATH so cryptsetup can
> +  # can dlopen() the token libraries
> +  postFixup = lib.optionals withLuks2ExternalTokens ''
> +    patchelf --add-rpath "${systemd}/lib/cryptsetup" $out/lib/libcryptsetup.so

We should delete this (as well as the `systemd` parameter at the top)
