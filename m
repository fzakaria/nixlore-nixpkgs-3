From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: Hygiene and `set -u`
Date: Fri, 04 Aug 2017 00:13:54 +0000
Message-ID: <27672.rc131288439@nixpkgs.nixlore.dev>
In-Reply-To: <27672.patch.2493454e13c2@nixpkgs.nixlore.dev>
References: <27672@nixpkgs.nixlore.dev> <27672.patch.2493454e13c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27672#discussion_r131288439
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -55,10 +62,10 @@ while [ $n -lt ${#params[*]} ]; do
> [...]
>      elif [ "$p" = -m32 ]; then
>          if [ -e @out@/nix-support/dynamic-linker-m32 ]; then
> -            NIX_LDFLAGS+=" -dynamic-linker $(cat @out@/nix-support/dynamic-linker-m32)"
> +            NIX_LDFLAGS+=" -dynamic-linker $(< @out@/nix-support/dynamic-linker-m32)"
>          fi
>      fi
> -    n=$((n + 1))
> +    n+=1

hmm you sure?

```
[grahamc@Morbo:~]$ declare -i n=0

[grahamc@Morbo:~]$ i+=1

[grahamc@Morbo:~]$ echo $i
1

[grahamc@Morbo:~]$ i+=1

[grahamc@Morbo:~]$ echo $i
11
```
