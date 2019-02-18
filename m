From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toybox: init at 0.8.0
Date: Mon, 18 Feb 2019 01:21:35 +0000
Message-ID: <55367.rc257535951@nixpkgs.nixlore.dev>
In-Reply-To: <55367.patch.88e69dbc5206@nixpkgs.nixlore.dev>
References: <55367@nixpkgs.nixlore.dev> <55367.patch.88e69dbc5206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55367#discussion_r257535951
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/toybox/default.nix b/pkgs/tools/misc/toybox/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +          echo "parseconfig: setting $NAME=$OPTION"
> +          echo "$NAME=$OPTION" >> .config
> +        fi
> +      done
> +    }
> +
> +    cat << EOF | parseconfig
> +    ${extraConfig}

Use
```nix
{
  # ...
  inherit extraConfig;
  passAsFile = [ "extraConfig" ];
}
```

instead. And then you can use this instead which works fairly well as far as I can see, because the build uses whatever value is set first:
```bash
make ${if enable...

cat $extraConfigPath .config > .config-
mv .config- .config

make oldconfig
```
