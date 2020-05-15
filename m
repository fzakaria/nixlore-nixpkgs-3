From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernel: enable module signing
Date: Fri, 15 May 2020 02:26:55 +0000
Message-ID: <87426.rc425531384@nixpkgs.nixlore.dev>
In-Reply-To: <87426.rc425529012@nixpkgs.nixlore.dev>
References: <87426@nixpkgs.nixlore.dev> <87426.rc425529012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87426#discussion_r425531384
X-GitHub-Login: eadwu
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

I thought it wouldn't be as much of a problem as the certs are generated on every kernel build since we don't supply one by default.

I also assumed that derivations in /nix/store wouldn't be writable by other things (if that's compromised I don't think anything I could do would be much better).
