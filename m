From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add `boot.initrd.credentials`
Date: Sun, 20 Dec 2026 18:24:10 +0000
Message-ID: <603760.rc4994372403@nixpkgs.nixlore.dev>
In-Reply-To: <603760.rc4993899838@nixpkgs.nixlore.dev>
References: <603760@nixpkgs.nixlore.dev> <603760.rc4993899838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603760#discussion_r4994372403
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -196,6 +270,75 @@ in
> [...]
> +          { "/etc/dropbear/dropbear_rsa_host_key" =
> +              ./secret-dropbear-key;
> +          }
> +        '';
> +      };
> +
> +      key = mkOption {
> +        default = null;

My thinking was that without secure boot it sort of doesn't matter, since an offline attacker would be able to access the secrets with minimal effort in such a case. When using `--with-key=auto-initrd`, to my knowledge `systemd-creds` selects `tpm2` if it detects a TPM2 chip, regardless of whether or not secure boot is enabled, so at best it just protects against drive loss.

I'm also wary of older / garbage TPMs where decrypting secrets may not work reliably.

Ideally `systemd-creds` would check for secure boot as well before picking `tpm2`. We could perform our own check as well, but I'm not too keen on that personally.

Alternatively, we could base it around `system.stateVersion`, with it being `null` if earlier than `27.05` and `auto-initrd` otherwise. Thoughts?

(also yes to adding `--allow-null`, I missed that part being required when a TPM is present)
