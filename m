From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernel: enable module signing
Date: Wed, 11 Nov 2020 11:26:55 +0000
Message-ID: <87426.rc521292636@nixpkgs.nixlore.dev>
In-Reply-To: <87426.rc425529012@nixpkgs.nixlore.dev>
References: <87426@nixpkgs.nixlore.dev> <87426.rc425529012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87426#discussion_r521292636
X-GitHub-Login: vikanezrimaya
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

I think you can load a module from anywhere if it's binary-compatible with your kernel.

Let's imagine the scenario: I somehow gained access to the `insmod` command (it loads a kernel module from a file and is a low-level interface to module loading facilities) and able to pass it any path (incorrect SUID configuration on a vulnerable program?). I could craft a kernel module for the same kernel you use (and I could make a reasonable guess by comparing the hashes, if you use a standard Nixpkgs kernel) and then inject it into the kernel.

If the private keys for signing kernel modules are in the /nix/store, I could try to exfiltrate them using the hashes to find the kernel directory (or just by using /run/booted-system?) and sign the module with them. Bam, I have kernel-level access.
