From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffado: 2.4.1 -> 2.4.2
Date: Mon, 23 Mar 2020 05:36:28 +0000
Message-ID: <83128.rc396221723@nixpkgs.nixlore.dev>
In-Reply-To: <83128.rc396117737@nixpkgs.nixlore.dev>
References: <83128@nixpkgs.nixlore.dev> <83128.rc396117737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83128#discussion_r396221723
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ffado/default.nix b/pkgs/os-specific/linux/ffado/default.nix
> @@ -1,35 +1,56 @@
> [...]
> -    sha256 = "0byr3kv58d1ryy60vr69fd868zlfkvl2gq9hl94dqdn485l9pq9y";
> +    sha256 = "09dxy6fkfnvzk45lpr74hkqymii8a45jzlq6054f3jz65m8qvj3d";
>    };
>  
> +  prePatch = ''
> +    substituteInPlace ./support/tools/ffado-diag.in \
> +      --replace /lib/modules/ "${kernel.dev}/lib/modules/" \
> +      --replace 'stdout ("uname", "-r").rstrip ()' '"${kernel.modDirVersion}"'

Thanks for the suggestion @roberth. I was inclined to do it in a similar fashion, but this seems to be the convention used in other packages.

Unfortunately, the suggested change does not work in all cases either as "current-system" is not always equal to the running system:

```
(4s) 0 ✓ [06:22:41] miminar@minap50: nixos (master *%>) > 
$ ls -l /run/current-system/kernel-modules/lib/modules/
total 9
dr-xr-xr-x 4 root root 16  1. led  1970 4.19.109
(0s) 0 ✓ [06:24:06] miminar@minap50: nixos (master *%>) > 
$ uname -r
4.19.91
```

Can you think of any other reliable approach?

What about the following?
```
/run/booted-system/kernel-modules/lib/modules/$(uname -r)/
```
