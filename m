From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init openra-mods
Date: Wed, 02 Jan 2019 04:28:09 +0000
Message-ID: <53163.rc244661626@nixpkgs.nixlore.dev>
In-Reply-To: <53163.patch.de396e1cab57@nixpkgs.nixlore.dev>
References: <53163@nixpkgs.nixlore.dev> <53163.patch.de396e1cab57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53163#discussion_r244661626
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra-mods/default.nix b/pkgs/games/openra-mods/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +
> +    mkdir -p $out/share/applications
> +    substitute ${./openra-mod.desktop} $out/share/applications/openra-${mod.name}.desktop \
> +      --subst-var-by name ${escapeShellArg mod.name} \
> +      --subst-var-by title ${escapeShellArg mod.title}
> +
> +    mkdir -p $out/share/doc/packages/openra-${mod.name}
> +    cp README.md $out/share/doc/packages/openra-${mod.name}/README.md

Can use
```bash
install -Dm444 README.md $out/share/doc/packages/openra-${mod.name}/README.md
```
it will even create the directory for you
