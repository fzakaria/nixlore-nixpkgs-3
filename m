From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] optee: 4.7.0 -> 4.11.0, add riscv support
Date: Tue, 15 Dec 2026 00:24:32 +0000
Message-ID: <602133.rc4922379531@nixpkgs.nixlore.dev>
In-Reply-To: <602133.rc4921885209@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev> <602133.rc4921885209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133#discussion_r4922379531
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215002432.1ezm7Sh5MxoJ2lA7a9_TFRTmiE0yMqusObbOqppyMic@z>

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

Same for openSBI

```nix
      riscvOpensbi = pkgs.opensbi.overrideAttrs {
        version = "0-unstable-2026-08-17";
        src = pkgs.fetchFromGitLab {
          owner = "riseproject/riscv-optee";
          repo = "opensbi";
          rev = "optee-ci-20260817";
          hash = "sha256-IdosWOwmK8cNOAxYq7aZGVNtSavj31aIi0+cC2kBcic=";
        };
      };
```
