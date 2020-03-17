From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad-unstable-small: init to build kicad-unstable's base on hydra
Date: Tue, 17 Mar 2020 18:15:15 +0000
Message-ID: <82634.rc393878072@nixpkgs.nixlore.dev>
In-Reply-To: <82634@nixpkgs.nixlore.dev>
References: <82634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82634#discussion_r393878072
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/update.sh b/pkgs/applications/science/electronics/kicad/update.sh
> @@ -54,7 +56,7 @@ now=$(date --iso-8601)
>  
>  file="${here}/versions.nix"
>  # just in case this runs in parallel
> -rand="$(head -c 3 /dev/urandom | base64)"
> +rand="$(cat /dev/urandom | tr -cd 'a-fA-F0-9' | head -c 5)"
>  tmp="${here}/,versions.nix.${rand}"

```suggestion
tmp="${here}/,versions.nix.$RANDOM"
```
