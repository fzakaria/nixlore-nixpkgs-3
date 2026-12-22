From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tangled-knot, tangled-bobbin, tangled-spindle: init at 1.20.2
Date: Tue, 22 Dec 2026 08:55:05 +0000
Message-ID: <605737.rc5014328222@nixpkgs.nixlore.dev>
In-Reply-To: <605737.patch.d84e31815ffa@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev> <605737.patch.d84e31815ffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737#discussion_r5014328222
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222085505.z6hyMZf5MOMriQTgK41eJ-4c9rUygoMLZ-BcsecygGs@z>

> diff --git a/pkgs/by-name/ta/tangled-knot/package.nix b/pkgs/by-name/ta/tangled-knot/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  zstd,
> +  rust-jemalloc-sys,
> +  sqlite,
> +  cacert,
> +  gitMinimal,
> +  writableTmpDirAsHomeHook,
> +  nix-update-script,
> +  nixosTests,

```suggestion
  nixosTests,
  
  withKnotMigrate ? stdenv.hostPlatform.isLinux,
```

knot-migrate only really supports Linux (it compiles to a placeholder println on other platforms, so we can save us the compilation time)
