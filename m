From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dovecot: More sieve options and precompiling of scripts
Date: Wed, 20 Apr 2022 14:15:39 +0000
Message-ID: <35536.rc854191364@nixpkgs.nixlore.dev>
In-Reply-To: <35536.rc750530666@nixpkgs.nixlore.dev>
References: <35536@nixpkgs.nixlore.dev> <35536.rc750530666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35536#discussion_r854191364
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dovecot/plugins/pigeonhole/compile.nix b/pkgs/servers/mail/dovecot/plugins/pigeonhole/compile.nix
> @@ -0,0 +1,38 @@
> [...]
> +      cp -a "$k" "$out/sieve/$k"
> +      if [[ ! -L "$k" ]]; then
> +        echo "Compiling $k"
> +        touch -m --date=@0 "$out/sieve/$k"
> +      else
> +        echo "Compiling $k -> $(readlink -f "$k")"
> +      fi
> +      ${dovecot_pigeonhole}/bin/sievec -c "${config}" "$out/sieve/$k"

Done!
