From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] applications.audio.luppp: new package (at version 1.2.0)
Date: Tue, 04 Dec 2018 10:33:19 +0000
Message-ID: <51473.rc238606808@nixpkgs.nixlore.dev>
In-Reply-To: <51473.rc238435255@nixpkgs.nixlore.dev>
References: <51473@nixpkgs.nixlore.dev> <51473.rc238435255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51473#discussion_r238606808
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/luppp/default.nix b/pkgs/applications/audio/luppp/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  buildPhase = ''
> +    ninja -j$NIX_BUILD_CORES -l$NIX_BUILD_CORES
> +  '';
> +
> +  installPhase = ''
> +    install -D luppp "$out/luppp"

When I removed the `installPhase` I get the following error:

```
[1/4] Generating version.hxx with a custom command.
[1/2] Installing files.
glibPreFixupPhase
post-installation fixup
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
builder for '/nix/store/wx48irks8dcg4xcsy3mpi46mf24aq63g-luppp-1.2.0.drv' failed to produce output path '/nix/store/wn81a3lpam4z5xp6dl6sdhx99g0nv5qn-luppp-1.2.0'
error: build of '/nix/store/wx48irks8dcg4xcsy3mpi46mf24aq63g-luppp-1.2.0.drv' failed
```

If I keep it as is, the package builds fine
