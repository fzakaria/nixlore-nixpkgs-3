From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Fri, 06 Feb 2026 04:58:52 +0000
Message-ID: <487497.rc2772284611@nixpkgs.nixlore.dev>
In-Reply-To: <487497.rc2772021486@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev> <487497.rc2772021486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#discussion_r2772284611
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260206045852.pkzvGKtkOOqXeqtKSbgQEJqREQVTr7dm-iZEVyaM9go@z>

> diff --git a/pkgs/by-name/cr/cryptsetup/package.nix b/pkgs/by-name/cr/cryptsetup/package.nix
> @@ -90,6 +95,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    enableParallelBuilding = true;
>  
> +  postFixup = lib.optionals withLuks2ExternalTokens ''
> +    patchelf --add-rpath "${systemd}/lib/cryptsetup" $out/lib/libcryptsetup.so

Cool. I didn't have a FIDO2 token handy but my TPM seemed to work fine.
