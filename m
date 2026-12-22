From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add `boot.initrd.credentials`
Date: Tue, 22 Dec 2026 19:04:49 +0000
Message-ID: <603760.rc5022449421@nixpkgs.nixlore.dev>
In-Reply-To: <603760.patch.984ffd72f685@nixpkgs.nixlore.dev>
References: <603760@nixpkgs.nixlore.dev> <603760.patch.984ffd72f685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603760#discussion_r5022449421
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -196,6 +270,79 @@ in
> [...]
> +        example = literalExpression ''[ "--tpm2-device=auto" ]'';
> +      };
> +
> +      decryptExtraArgs = mkOption {
> +        default = [ ];
> +        type = types.listOf types.str;
> +        description = ''
> +          Extra arguments passed to {command}`systemd-creds decrypt`.

It should probably explained that currently it's not very easy to bind secrets to a TPM2 policy if you are not using signed PCR policies because you would bind it to the current system rather than the installed system. This throws us back to the need of pcrlock for secrets.
