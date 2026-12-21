From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wayscriber: 0.9.21 -> 0.9.33, add devmobasa and PerchunPak as maintainers
Date: Mon, 21 Dec 2026 19:12:31 +0000
Message-ID: <582779.rc5006517822@nixpkgs.nixlore.dev>
In-Reply-To: <582779.patch.0c62872bab42@nixpkgs.nixlore.dev>
References: <582779@nixpkgs.nixlore.dev> <582779.patch.0c62872bab42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582779#discussion_r5006517822
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221191231.3hh-dtrfey-089ylafH9ywXWsOiYox6WtTIVeZ_tCgg@z>

> diff --git a/pkgs/by-name/wa/wayscriber/package.nix b/pkgs/by-name/wa/wayscriber/package.nix
> @@ -4,44 +4,96 @@
> [...]
> +      --replace-fail "/bin/sh" "${runtimeShell}" \
> +      --replace-fail "/usr/bin/wayscriber" "$out/bin/wayscriber" \
> +      --replace-fail "/usr/local/bin:/usr/bin:/bin" \
> +        "${
> +          lib.makeBinPath [
> +            grim
> +            slurp
> +            wl-clipboard

We should put the runtime dependencies using

```
preFixup = ''
  gappsWrapperArgs+=(--suffix PATH : ${lib.makeBinPath [ grim slurp wl-clipboard ]})
'';
```

Instead of putting them exclusively in the systemd unit.
