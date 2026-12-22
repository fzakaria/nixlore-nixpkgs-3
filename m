From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tangled-knot, tangled-bobbin, tangled-spindle: init at 1.20.2
Date: Tue, 22 Dec 2026 08:53:18 +0000
Message-ID: <605737.rc5014303342@nixpkgs.nixlore.dev>
In-Reply-To: <605737.patch.92fe15db2b9d@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev> <605737.patch.92fe15db2b9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737#discussion_r5014303342
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222085318.MDAEjOxh-sTx88Ahy7IZ-EjTuB-VMlcg8Fl2CsuCdF0@z>

> diff --git a/pkgs/by-name/ta/tangled-knot/package.nix b/pkgs/by-name/ta/tangled-knot/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  cargoHash = "sha256-5aLpTKwO720S/9WROkh/mLcqHLpve8eSUsMTm/h5fHM=";
> +
> +  cargoBuildFlags = [
> +    "--package"
> +    "knot-server"
> +    "--package"
> +    "knot-migrate"
> +  ];

```suggestion
  cargoBuildFlags = [
    "--package"
    "knot-server"
  ] ++ lib.optionals withKnotMigrate [
    "--package"
    "knot-migrate"
  ];
```
