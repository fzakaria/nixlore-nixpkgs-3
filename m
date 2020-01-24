From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enum4linux: init at 0.8.9
Date: Fri, 24 Jan 2020 01:17:23 +0000
Message-ID: <78311.rc370435909@nixpkgs.nixlore.dev>
In-Reply-To: <78311.patch.6e83d1687eb1@nixpkgs.nixlore.dev>
References: <78311@nixpkgs.nixlore.dev> <78311.patch.6e83d1687eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78311#discussion_r370435909
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/enum4linux/default.nix b/pkgs/tools/security/enum4linux/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  buildInputs = [samba perl];
> +
> +  unpackPhase = ''
> +    tar xzf ${src}
> +  '';
> +
> +  installPhase = ''

This is how I might write my `installPhase`:

```
  installPhase = ''
    mkdir -p $out/bin
    cp enum4linux.pl $out/bin/

    wrapProgram $out/bin/enum4linux.pl \
      --prefix PATH : ${stdenv.lib.makeBinPath [ openldap samba ]}
  '';
```

The problem with the `enum4linux.pl` script which your package produces, the `enum4linux.pl` which ends up in the users `bin` folder is that it doesn't have `samba` (or `openldap`) in the `PATH`. If you tested this tool and it worked for you it is because you tested it in an environment where you had already added `samba` into your `PATH`, which isn't reproducible. By including the `wrapProgram` with `makeBinPath` we ensure that `enum4linux.pl` will always have access to `samba` (and `openldap`) in a way that is completely reproducible.
