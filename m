From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NetLogo: init 6.0.4
Date: Sat, 10 Nov 2018 20:57:48 +0000
Message-ID: <49376.rc232465698@nixpkgs.nixlore.dev>
In-Reply-To: <49376.patch.fa623ad828ee@nixpkgs.nixlore.dev>
References: <49376@nixpkgs.nixlore.dev> <49376.patch.fa623ad828ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49376#discussion_r232465698
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/netlogo/default.nix b/pkgs/applications/science/misc/netlogo/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  buildInputs = [ makeWrapper ];
> +
> +
> +  installPhase = ''
> +    mkdir -pv $out/share/netlogo
> +    cp -rv app readme.md $out/share/netlogo
> +
> +    # launcher with `cd` is required b/c otherwise the model library isn't usable

This can be simplified like this with `makeWrapper`

```
makeWrapper "${jre}/bin/java" "$out/bin/netlogo" \
      --run "cd $out/share/netlogo/app" \
      --add-flags "-jar netlogo-${version}.jar"
```

See [pkgs/build-support/setup-hooks/make-wrapper.sh](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/make-wrapper.sh)
