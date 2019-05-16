From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Thu, 16 May 2019 08:34:38 +0000
Message-ID: <61312.rc284595311@nixpkgs.nixlore.dev>
In-Reply-To: <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r284595311
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/tsm.nix b/nixos/modules/services/backup/tsm.nix
> @@ -0,0 +1,151 @@
> [...]
> +let
> +
> +  options.services.tsmBackup = {
> +    enable = lib.options.mkEnableOption ''
> +      IBM Spectrum Protect (Tivoli Storage Manager, TSM)
> +      client system configuration and backup service
> +    '';
> +    ip6 = lib.options.mkEnableOption

```suggestion
    enableIPv6 = lib.options.mkEnableOption
```
