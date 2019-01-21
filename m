From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: allow customizing the kernel RANDSTRUCT seed
Date: Mon, 21 Jan 2019 23:09:08 +0000
Message-ID: <53826.rc249599884@nixpkgs.nixlore.dev>
In-Reply-To: <53826.patch.a258015d3a0e@nixpkgs.nixlore.dev>
References: <53826@nixpkgs.nixlore.dev> <53826.patch.a258015d3a0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53826#discussion_r249599884
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -111,7 +114,7 @@ let
>          if [ -f scripts/gcc-plugins/gen-random-seed.sh ]; then
>            substituteInPlace scripts/gcc-plugins/gen-random-seed.sh \
>              --replace NIXOS_RANDSTRUCT_SEED \
> -            $(echo ${src} ${configfile} | sha256sum | cut -d ' ' -f 1 | tr -d '\n')
> +            $(echo ${randstructSeed} ${src} ${configfile} | sha256sum | cut -d ' ' -f 1 | tr -d '\n')

you may remove space in `${randstructSeed} ${src}` and this won't trigger kernel (and pkgs) rebuild. Maybe like
```
${lib.concatMapStringsSep " " builtins.toString [randstructSeed src configfile]}
``` 
or maybe just `${configfile}` -> `${randstructSeed + configfile}`
