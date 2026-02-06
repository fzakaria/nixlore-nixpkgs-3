From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Fri, 06 Feb 2026 02:55:07 +0000
Message-ID: <487497.rc2772021486@nixpkgs.nixlore.dev>
In-Reply-To: <487497.patch.17cc9898e82b@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev> <487497.patch.17cc9898e82b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#discussion_r2772021486
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260206025507.4hDoDJ0eMnFTHlaTheuK3Oj_KzH_C1XgSfu1En9orIA@z>

> diff --git a/pkgs/by-name/cr/cryptsetup/package.nix b/pkgs/by-name/cr/cryptsetup/package.nix
> @@ -90,6 +95,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    enableParallelBuilding = true;
>  
> +  postFixup = lib.optionals withLuks2ExternalTokens ''
> +    patchelf --add-rpath "${systemd}/lib/cryptsetup" $out/lib/libcryptsetup.so

As it turns out, we can just drop the systemd changes and use `/run/current-system/sw/lib/cryptsetup` here (and above) to break the circular dependency;

```
$ ls /run/current-system/sw/lib/cryptsetup
libcryptsetup-token-systemd-fido2.so  libcryptsetup-token-systemd-pkcs11.so  libcryptsetup-token-systemd-tpm2.so
```

See if that works for you, and then we can leave it on by default.
