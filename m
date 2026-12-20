From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add `boot.initrd.credentials`
Date: Sun, 20 Dec 2026 16:28:49 +0000
Message-ID: <603760.rc4993909856@nixpkgs.nixlore.dev>
In-Reply-To: <603760.patch.8c3862a2b89b@nixpkgs.nixlore.dev>
References: <603760@nixpkgs.nixlore.dev> <603760.patch.8c3862a2b89b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603760#discussion_r4993909856
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220162849.QJv8J_cTwbTLeSiblVkQUcfG6LExr_3TlUJyYdnDmrY@z>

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

I don't think the test should do that, but it's a bit difficult because the key type will make these dependencies optional or mandatory. Any idea?
