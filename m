From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tmp: allow customizing tmpfs options
Date: Sat, 23 May 2026 22:13:26 +0000
Message-ID: <495404.rc3293550761@nixpkgs.nixlore.dev>
In-Reply-To: <495404.patch.e3064ff42953@nixpkgs.nixlore.dev>
References: <495404@nixpkgs.nixlore.dev> <495404.patch.e3064ff42953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495404#discussion_r3293550761
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260523221326.aEBIr8kTFTuzZ112VJKXv6foiqUhDvpcmt6yu0VSsV0@z>

> diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
> @@ -60,25 +60,52 @@ in
> [...]
> +        '';
> +      };
>      };
>    };
>  
>    config = {
> -    # When changing remember to update /tmp mount in virtualisation/qemu-vm.nix
> +    boot.tmp.tmpfsFinalOptions = [

```suggestion
    boot.tmp.tmpfsOptions = options.boot.tmp.tmpfsOptions.default ++ [
```
I think this would be nicer to avoud the tmpfsFinalOptions.
