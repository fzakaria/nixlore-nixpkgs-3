From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] cq-editor: init at 0.7.0
Date: Mon, 02 Feb 2026 10:15:03 +0000
Message-ID: <486070.rc2753574265@nixpkgs.nixlore.dev>
In-Reply-To: <486070.patch.65ecc6aec75f@nixpkgs.nixlore.dev>
References: <486070@nixpkgs.nixlore.dev> <486070.patch.65ecc6aec75f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486070#discussion_r2753574265
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260202101503.PktfK30syqDD9WQKkwJ92--ty0mj77Cp51zZg2t2cRY@z>

> diff --git a/pkgs/development/python-modules/trame-vuetify/default.nix b/pkgs/development/python-modules/trame-vuetify/default.nix
> @@ -0,0 +1,122 @@
> [...]
> +    stripRoot = false;
> +  };
> +
> +  npmRoot = "vue2";
> +
> +  npmDeps = fetchNpmDeps {
> +    inherit (finalAttrs) src;
> +    sourceRoot = finalAttrs.npmRoot;

```suggestion
    sourceRoot = "${finalAttrs.src.name}/${finalAttrs.npmRoot}";
```

I run into error building trame-vuetify:
```
error: Cannot build '/nix/store/2wn5ygpvz6a2qy8k35zgqdvsm64kz5f4-npm-deps.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/4zm2jbrj7sagiw0j09svlaal8hnb9c3y-npm-deps
       Last 4 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/50m4xzgvrb3v8crpv4dnf9ha0dyxhflc-source
       > source root is vue2
       > chmod: cannot access 'vue2': No such file or directory
       For full logs, run:
         nix log /nix/store/2wn5ygpvz6a2qy8k35zgqdvsm64kz5f4-npm-deps.drv
error: Cannot build '/nix/store/lc3wp7pgsg135iq4w6kqzc1z7nlsalm3-python3.13-trame-vuetify-3.2.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3p8f5lmagikfn6yckc5lpb04g4w4n34b-python3.13-trame-vuetify-3.2.0-dist
         /nix/store/a7hfbvijn2cxvm2r17fkp6jsy672brm7-python3.13-trame-vuetify-3.2.0
```
