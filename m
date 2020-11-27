From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperspace: init at 1.1.4
Date: Fri, 27 Nov 2020 09:34:38 +0000
Message-ID: <73564.rc531483211@nixpkgs.nixlore.dev>
In-Reply-To: <73564.patch.b155ba0ce63b@nixpkgs.nixlore.dev>
References: <73564@nixpkgs.nixlore.dev> <73564.patch.b155ba0ce63b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73564#discussion_r531483211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hyperspace/default.nix b/pkgs/applications/misc/hyperspace/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    mkdir -p $out/bin
> +    ln -s $out/share/hyperspace/hyperspace $out/bin/hyperspace
> +
> +    rm -vrf $out/share/hyperspace/{libGLESv2.so,libEGL.so,swiftshader}
> +
> +    substituteInPlace $out/share/applications/hyperspace.desktop \
> +     --replace 'Exec="/opt/Hyperspace Desktop/hyperspace"' \
> +               'Exec="$out/bin/hyperspace"'

```suggestion
    mkdir -p $out

    mv ./usr/* $out/
    mv ./opt/Hyperspace\ Desktop $out/share/hyperspace

    mkdir -p $out/bin
    ln -s $out/share/hyperspace/hyperspace $out/bin/hyperspace

    rm -vrf $out/share/hyperspace/{libGLESv2.so,libEGL.so,swiftshader}

    substituteInPlace $out/share/applications/hyperspace.desktop \
     --replace 'Exec="/opt/Hyperspace Desktop/hyperspace"' \
               'Exec="$out/bin/hyperspace"'
```
