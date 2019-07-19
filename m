From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] foliate: init at 1.5.3
Date: Fri, 19 Jul 2019 03:29:59 +0000
Message-ID: <64536.rc305190404@nixpkgs.nixlore.dev>
In-Reply-To: <64536.patch.90e2e171e506@nixpkgs.nixlore.dev>
References: <64536@nixpkgs.nixlore.dev> <64536.patch.90e2e171e506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64536#discussion_r305190404
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/foliate/default.nix b/pkgs/applications/office/foliate/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  # Improvements/alternatives welcome, but this seems to work for now :/.
> +  # See: https://github.com/NixOS/nixpkgs/issues/31168#issuecomment-341793501
> +  postInstall = ''
> +    sed -e $'2iimports.package._findEffectiveEntryPointName = () => \'com.github.johnfactotum.Foliate\' ' \
> +      -i $out/bin/com.github.johnfactotum.Foliate
> +
> +    # Also, create alias for sane usage from commandline, sheesh:
> +    ln -s $out/bin/com.github.johnfactotum.Foliate $out/bin/foliate

I think this would only be appropriate if all applications that RDDN their binaries to have an alias like this.
```suggestion
```
