From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 2.5.1 -> 2.6.6
Date: Sat, 19 Dec 2026 16:08:49 +0000
Message-ID: <603606.rc4988716134@nixpkgs.nixlore.dev>
In-Reply-To: <603606.patch.37d7709b6ed3@nixpkgs.nixlore.dev>
References: <603606@nixpkgs.nixlore.dev> <603606.patch.37d7709b6ed3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603606#discussion_r4988716134
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219160849.nbEpxLwZ9JQuKpLOj6enavU5Ts8jiUxA4re3gnWIFTw@z>

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -1,227 +1,370 @@
> [...]
> -
> -    runHook postConfigure
> -  '';
> +    buildPhase = ''
> +      export HOME="$TMPDIR"
> +      export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
> +      export ZIG_GLOBAL_CACHE_DIR="$TMPDIR/zig-cache"
> +      mkdir -p "$ZIG_GLOBAL_CACHE_DIR"

```suggestion
      export ZIG_GLOBAL_CACHE_DIR=$(mktemp -d)
```
