From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add `boot.initrd.credentials`
Date: Sun, 20 Dec 2026 18:32:51 +0000
Message-ID: <603760.rc4994405783@nixpkgs.nixlore.dev>
In-Reply-To: <603760.rc4993913437@nixpkgs.nixlore.dev>
References: <603760@nixpkgs.nixlore.dev> <603760.rc4993913437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603760#discussion_r4994405783
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

I based this on prior art, e.g. in `nixos/modules/system/boot/systemd/fido2.nix`. Right now, `systemd-creds` accepts `libcrypto.so.4` and `libcrypto.so.3`, so we could also just use `libcrypto.so` and target the symlink, since whatever it points to is copied over as well.
