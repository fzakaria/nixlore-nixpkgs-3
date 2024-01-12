From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dovecot: More sieve options and precompiling of scripts
Date: Fri, 12 Jan 2024 22:07:54 +0000
Message-ID: <35536.rc1450970016@nixpkgs.nixlore.dev>
In-Reply-To: <35536.patch.d63fe23be038@nixpkgs.nixlore.dev>
References: <35536@nixpkgs.nixlore.dev> <35536.patch.d63fe23be038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35536#discussion_r1450970016
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dovecot/plugins/pigeonhole/compile.nix b/pkgs/servers/mail/dovecot/plugins/pigeonhole/compile.nix
> @@ -0,0 +1,38 @@
> [...]
> +      if [[ ! -L "$k" ]]; then
> +        echo "Compiling $k"
> +        touch -m --date=@0 "$out/sieve/$k"
> +      else
> +        echo "Compiling $k -> $(readlink -f "$k")"
> +      fi
> +      sievec -c "${config}" "$out/sieve/$k"
> +    done

```suggestion
    while IFS= read -r k; do
      mkdir -p "$out/sieve/$(dirname "$k")"
      cp -a "$k" "$out/sieve/$k"
      if [[ ! -L "$k" ]]; then
        echo "Compiling $k"
        touch -m --date=@0 "$out/sieve/$k"
      else
        echo "Compiling $k -> $(readlink -f "$k")"
      fi
      sievec -c "${config}" "$out/sieve/$k"
    done < <(find -name '*.sieve')
```
to handle files with spaces
