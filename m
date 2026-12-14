From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] optee: 4.7.0 -> 4.11.0, add riscv support
Date: Mon, 14 Dec 2026 18:25:56 +0000
Message-ID: <602133.rc4918091099@nixpkgs.nixlore.dev>
In-Reply-To: <602133.patch.e48176d9fd66@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev> <602133.patch.e48176d9fd66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133#discussion_r4918091099
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214182556.eBl3WK6CcbhmK866kF3z37GiyIC4FAHMbHX_YsT4qR8@z>

> diff --git a/pkgs/misc/optee-os/default.nix b/pkgs/misc/optee-os/default.nix
> @@ -24,18 +26,46 @@ let
> [...]
> +          "ta_rv${if is64bit then "64" else "32"}"
> +        else
> +          {
> +            "arm" = "ta_arm32";
> +            "arm64" = "ta_arm64";
> +          }
> +          .${stdenv.hostPlatform.linuxArch};
> +

```suggestion
          {
            "arm" = "ta_arm32";
            "aarch64" = "ta_arm64";
            "riscv32" = "ta_rv32";
            "riscv64" = "ta_rv64";
          }
          .${stdenv.hostPlatform.qemuArch};

```
