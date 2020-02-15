From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hover: init at 0.43.0
Date: Sat, 15 Feb 2020 21:03:31 +0000
Message-ID: <80075.rc379855957@nixpkgs.nixlore.dev>
In-Reply-To: <80075.patch.9b2b4afeafbd@nixpkgs.nixlore.dev>
References: <80075@nixpkgs.nixlore.dev> <80075.patch.9b2b4afeafbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80075#discussion_r379855957
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hover/default.nix b/pkgs/development/tools/hover/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  postPatch = ''
> +    sed -i 's|@assetsFolder@|'"''${bin}/share/assets"'|g' internal/fileutils/assets.go
> +  '';
> +
> +  preBuild = ''
> +     unzip $libFlutter
> +     lib=$(mktemp -d)
> +     mv libflutter_engine.so $lib/

```
mv: cannot stat 'libflutter_engine.so': No such file or directory
```

On Darwin, the file should end with `.dylib` instead `.so`.
