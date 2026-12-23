From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastrpc: init at 1.0.10
Date: Wed, 23 Dec 2026 11:30:31 +0000
Message-ID: <595228.rc5031828832@nixpkgs.nixlore.dev>
In-Reply-To: <595228.patch.f2c69d70c5e2@nixpkgs.nixlore.dev>
References: <595228@nixpkgs.nixlore.dev> <595228.patch.f2c69d70c5e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595228#discussion_r5031828832
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223113031.keyK43Sz5JDLPseCiRy9rcrEqnmuBeXP4itzO6RO9_U@z>

> diff --git a/nixos/modules/services/hardware/fastrpc.md b/nixos/modules/services/hardware/fastrpc.md
> @@ -0,0 +1,31 @@
> +# Qualcomm FastRPC {#module-services-fastrpc}
> +
> +```nix
> +{ pkgs, ... }:
> +{
> +  services.fastrpc = {
> +    enable = true;
> +    boardPackage = pkgs.callPackage ./board-dsp.nix { };

```nix
pkgs.callPackage ./board-dsp.nix { };
```

This is non-intuitive documentation, we need to think about convenient way of passing DSP blobs, i'd suggest something like passing a list of blobs (but this can be also challenging because we still cannot merge retail firmware from windows partitionsexcept for nixos-hardware repo probably)

At least this strange`./board-dsp.nix` should be replaced with something more explicit, maybe direct `pkgs.runCommand` which shows blob extraction from retail socPackage
