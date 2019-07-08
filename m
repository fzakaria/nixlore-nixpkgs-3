From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawio: init at 10.8.0
Date: Mon, 08 Jul 2019 22:45:17 +0000
Message-ID: <64109.rc301330737@nixpkgs.nixlore.dev>
In-Reply-To: <64109.patch.f658a3c80754@nixpkgs.nixlore.dev>
References: <64109@nixpkgs.nixlore.dev> <64109.patch.f658a3c80754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64109#discussion_r301330737
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawio/default.nix b/pkgs/applications/graphics/drawio/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    # Update binary path
> +    substituteInPlace $out/share/applications/draw.io.desktop \
> +      --replace /opt/draw.io/draw.io $out/bin/draw.io
> +  '';
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ stdenv.cc.cc systemd ]}

I think this can be replaced with
```
runtimeDependencies = [
  stdenv.cc.cc
  systemd
];
```

> autoPatchelfHook 
> You can also specify a runtimeDependencies environment variable which lists dependencies that are unconditionally added to all executables. 

If it doesn't work you may need to add
`dontPatchELF = true;`
