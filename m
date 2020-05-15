From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernel: enable module signing
Date: Fri, 15 May 2020 18:43:08 +0000
Message-ID: <87426.rc425983432@nixpkgs.nixlore.dev>
In-Reply-To: <87426.rc425529012@nixpkgs.nixlore.dev>
References: <87426@nixpkgs.nixlore.dev> <87426.rc425529012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87426#discussion_r425983432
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

For my specific use case for this PR, it's to modprobe out of tree modules doing the boot phase. The only modules in the initrd are the result of a nix derivation so I'd expect that nothing would be compromised there.

I'm not sure if you can `modprobe` modules that aren't in the nix store, but if you can, then yeah, that would be a problem.

If it's just the act of signing arbitrary modules, then if the above isn't possible, then it shouldn't really matter, since if you can't use it, it doesn't make a difference?
