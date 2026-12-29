From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add `boot.initrd.credentials`
Date: Tue, 29 Dec 2026 11:43:26 +0000
Message-ID: <603760.rc5085336975@nixpkgs.nixlore.dev>
In-Reply-To: <603760.patch.984ffd72f685@nixpkgs.nixlore.dev>
References: <603760@nixpkgs.nixlore.dev> <603760.patch.984ffd72f685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603760#discussion_r5085336975
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd-secrets.nix b/nixos/modules/system/boot/systemd/initrd-secrets.nix
> @@ -5,19 +5,37 @@
> [...]
> +        (lib.mapAttrs' (
> +          dest: source:
> +          lib.nameValuePair "/.initrd-secrets/${dest}" { source = if source == null then dest else source; }
> +        ) config.boot.initrd.secrets)
>      );
>  
> -    # Copy secrets to their respective locations
> +    # dlopened by systemd-creds, invisible to make-initrd-ng

This should not be invisible to make-initrd-ng. systemd should have [dlopen ELF metadata](https://uapi-group.org/specifications/specs/elf_dlopen_metadata/) for everything it dlopens, which make-initrd-ng knows how to use.
