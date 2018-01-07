From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Debian ucode update for CVE-2017-5715 (Spectre)
Date: Sun, 07 Jan 2018 13:29:09 +0000
Message-ID: <33563.rc160049476@nixpkgs.nixlore.dev>
In-Reply-To: <33563.patch.bf0aa386deab@nixpkgs.nixlore.dev>
References: <33563@nixpkgs.nixlore.dev> <33563.patch.bf0aa386deab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33563#discussion_r160049476
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/cpu/intel-microcode.nix b/nixos/modules/hardware/cpu/intel-microcode.nix
> @@ -7,23 +7,30 @@ with lib;
> [...]
> +        default = false;
> +        type = types.bool;
> +        description = ''
> +          Update the CPU microcode for Intel processors.
> +        '';
> +      };
> +      microcodePackage = mkOption {
> +        default = pkgs.micrcodeIntel;

typo:

```diff
-        default = pkgs.micrcodeIntel; 
+        default = pkgs.microcodeIntel; 
```
