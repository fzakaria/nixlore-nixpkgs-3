From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rhine-music: init at 1.3.25
Date: Sat, 21 Nov 2026 11:30:19 +0000
Message-ID: <587941.rc4652243674@nixpkgs.nixlore.dev>
In-Reply-To: <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
References: <587941@nixpkgs.nixlore.dev> <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587941#discussion_r4652243674
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121113019.3EO5zOoRgfMFHFjJ5cp18_3g1xwkrxQHfcXtm2xD3k8@z>

> diff --git a/pkgs/by-name/rh/rhine-music/package.nix b/pkgs/by-name/rh/rhine-music/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +      categories = [
> +        "AudioVideo"
> +        "Audio"
> +        "Player"
> +      ];
> +    })
> +  ];
> +

Let's expose `bridgeDeps` in `passthru` and add `nix-update-script` with `--subpackage=bridgeDeps` so both lockfile hashes stay updated automatically. See [`passthru.updateScript`](https://nixos.org/manual/nixpkgs/stable/#var-passthru-updateScript).

```suggestion

  passthru = {
    inherit (finalAttrs) bridgeDeps;
    updateScript = nix-update-script {
      extraArgs = [ "--subpackage=bridgeDeps" ];
    };
  };
```
