From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffado: 2.4.1 -> 2.4.2
Date: Mon, 23 Mar 2020 08:24:13 +0000
Message-ID: <83128.rc396276425@nixpkgs.nixlore.dev>
In-Reply-To: <83128.rc396117737@nixpkgs.nixlore.dev>
References: <83128@nixpkgs.nixlore.dev> <83128.rc396117737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83128#discussion_r396276425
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

Oops, `booted-system` is what I had in mind, but not what I wrote. Good catch!
