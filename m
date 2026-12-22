From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add `boot.initrd.credentials`
Date: Tue, 22 Dec 2026 19:15:11 +0000
Message-ID: <603760.rc5022580031@nixpkgs.nixlore.dev>
In-Reply-To: <603760.rc4993913437@nixpkgs.nixlore.dev>
References: <603760@nixpkgs.nixlore.dev> <603760.rc4993913437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603760#discussion_r5022580031
X-GitHub-Login: RaitoBezarius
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

Let's use the libcrypto.so, I didn't know about fido2.nix, I find this meh.
