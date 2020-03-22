From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffado: 2.4.1 -> 2.4.2
Date: Sun, 22 Mar 2020 17:11:33 +0000
Message-ID: <83128.rc396117737@nixpkgs.nixlore.dev>
In-Reply-To: <83128.patch.dd2e6d3d4a63@nixpkgs.nixlore.dev>
References: <83128@nixpkgs.nixlore.dev> <83128.patch.dd2e6d3d4a63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83128#discussion_r396117737
X-GitHub-Login: roberth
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

This looks a bit fragile; a different kernel may be running, because of `nixos-rebuild switch` or because a different kernel was specified in NixOS configuration. This seems to be the best location to find modules:

    /run/current-system/kernel-modules/lib/modules/$(uname -r)/

So probably all you want to do is

```suggestion
      --replace /lib/modules/ "/run/current-system/kernel-modules/lib/modules/"
```

I haven't tested this, but it seems like an improvement.
