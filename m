From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add `boot.initrd.credentials`
Date: Sun, 20 Dec 2026 16:29:46 +0000
Message-ID: <603760.rc4993913437@nixpkgs.nixlore.dev>
In-Reply-To: <603760.patch.984ffd72f685@nixpkgs.nixlore.dev>
References: <603760@nixpkgs.nixlore.dev> <603760.patch.984ffd72f685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603760#discussion_r4993913437
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220162946.10w0inBl_-3NTCJ1DWwyAFgAVNekjmTes_bWbAdvCWc@z>

> diff --git a/nixos/modules/system/boot/systemd/initrd-secrets.nix b/nixos/modules/system/boot/systemd/initrd-secrets.nix
> @@ -5,19 +5,37 @@
> [...]
> +        ) config.boot.initrd.secrets)
>      );
>  
> -    # Copy secrets to their respective locations
> +    # dlopened by systemd-creds, invisible to make-initrd-ng
> +    boot.initrd.systemd.storePaths = lib.optional (
> +      config.boot.initrd.credentials.creds != { }
> +    ) "${pkgs.openssl.out}/lib/libcrypto.so.3";

Looks like the wrong hardcoding to me. Perhaps we could use `getLib` or other techniques to avoid having to bump this on SONAME bumps?
