From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernel: enable module signing
Date: Fri, 15 May 2020 15:59:38 +0000
Message-ID: <87426.rc425897963@nixpkgs.nixlore.dev>
In-Reply-To: <87426.rc425529012@nixpkgs.nixlore.dev>
References: <87426@nixpkgs.nixlore.dev> <87426.rc425529012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87426#discussion_r425897963
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -220,6 +220,14 @@ let
> [...]
> +        # Keep generated certificates to sign out of tree modules
> +        mkdir -p $dev/lib/modules/${modDirVersion}/build/certs
> +        for f in certs/signing_key.pem certs/signing_key.x509; do
> +          if [ -f "$buildRoot/$f" ]; then
> +            cp $buildRoot/$f $dev/lib/modules/${modDirVersion}/build/certs
> +          fi
> +        done
> +

I'm not sure I understand? As long as the key is in the store, you can just take it and sign an arbitrary module with it, without ever needing to touch anything else in the nix store, right?
