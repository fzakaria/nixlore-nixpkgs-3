From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] optee: 4.7.0 -> 4.11.0, add riscv support
Date: Tue, 15 Dec 2026 00:22:56 +0000
Message-ID: <602133.rc4922365688@nixpkgs.nixlore.dev>
In-Reply-To: <602133.rc4921885209@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev> <602133.rc4921885209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133#discussion_r4922365688
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215002256.S6dT8v9oI4yZpg9gmMv9YhpgM5CAa4o25lWKuQTeCQc@z>

> diff --git a/pkgs/misc/optee-os/default.nix b/pkgs/misc/optee-os/default.nix
> @@ -24,18 +26,44 @@ let
> [...]
>  
>      let
> -      inherit (stdenv.hostPlatform) is32bit is64bit;
> +      inherit (stdenv.hostPlatform)
> +        is64bit
> +        isAarch32
> +        isAarch64
> +        isRiscV

Idk if it's okay to ship vendored pinned kernel just for the test

```nix
      riscvKernel = pkgs.buildLinux {
        version = "6.19.0-rc2";
        src = pkgs.fetchFromGitLab {
          owner = "riseproject/riscv-optee";
          repo = "linux";
          rev = "optee-ci-20260817";
          hash = "sha256-plMgIsiyPS+oaQjI7aii2H5hSD0dChb8pDPbrvPmRK4=";
        };
        structuredExtraConfig = with lib.kernel; {
          OPTEE = yes;
          RISCV_SBI_MPXY_MBOX = yes;
        };
      };
 ```
