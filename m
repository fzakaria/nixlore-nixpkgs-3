From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add `boot.initrd.credentials`
Date: Sun, 20 Dec 2026 16:26:16 +0000
Message-ID: <603760.rc4993899838@nixpkgs.nixlore.dev>
In-Reply-To: <603760.patch.984ffd72f685@nixpkgs.nixlore.dev>
References: <603760@nixpkgs.nixlore.dev> <603760.patch.984ffd72f685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603760#discussion_r4993899838
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220162616.kTTNqrqTQNWqyMJQG83V6aV6svNMe4CH_xuGdTGfNgw@z>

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

I wonder if we should make it `default = null;` now that we have the insecure initrd secrets alongside.
Also, unless we have `--allow-null` on the decryption side, under UEFI Secure Boot or TPM2 presence, null encrypted secrets are going to be rejected with EHWPOISON.

Either, we need to pass `--allow-null` explicitly or we should change that default.
