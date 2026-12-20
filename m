From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add `boot.initrd.credentials`
Date: Sun, 20 Dec 2026 18:55:38 +0000
Message-ID: <603760.rc4994494351@nixpkgs.nixlore.dev>
In-Reply-To: <603760.rc4993909856@nixpkgs.nixlore.dev>
References: <603760@nixpkgs.nixlore.dev> <603760.rc4993909856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603760#discussion_r4994494351
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/initrd-secrets-encrypted.nix b/nixos/tests/initrd-secrets-encrypted.nix
> @@ -0,0 +1,125 @@
> [...]
> +        boot.initrd.credentials.creds."/test" = secret;
> +        # During the image build auto-initrd falls back to the null key;
> +        # installing the bootloader at runtime with the TPM present uses TPM2.
> +        boot.initrd.credentials.key = "auto-initrd";
> +
> +        boot.initrd.kernelModules = [ "tpm_tis" ];
> +        boot.initrd.systemd.services.initrd-nixos-copy-secrets = {
> +          wants = [ "tpm2.target" ];

Thought it needed `wants` for some reason, but turns out having `after` is enough.
