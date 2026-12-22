From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tangled-knot, tangled-bobbin, tangled-spindle: init at 1.20.2
Date: Tue, 22 Dec 2026 08:54:32 +0000
Message-ID: <605737.rc5014320598@nixpkgs.nixlore.dev>
In-Reply-To: <605737.patch.014cf9f39ca2@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev> <605737.patch.014cf9f39ca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737#discussion_r5014320598
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222085432.GjVwSXsC8MgC0_KJl7N20yZmtIqv_Wf5H5ERZnSsCLM@z>

> diff --git a/pkgs/by-name/ta/tangled-knot/package.nix b/pkgs/by-name/ta/tangled-knot/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    aws-lc
> +    zstd
> +    rust-jemalloc-sys
> +    sqlite
> +  ];

```suggestion
  buildInputs = [
    aws-lc
    zstd
    rust-jemalloc-sys
  ] ++ lib.optionals withKnotMigrate [
    sqlite
  ];
```
