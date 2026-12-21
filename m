From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wayscriber: 0.9.21 -> 0.9.33, add devmobasa and PerchunPak as maintainers
Date: Mon, 21 Dec 2026 19:13:20 +0000
Message-ID: <582779.rc5006527064@nixpkgs.nixlore.dev>
In-Reply-To: <582779.patch.0c62872bab42@nixpkgs.nixlore.dev>
References: <582779@nixpkgs.nixlore.dev> <582779.patch.0c62872bab42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582779#discussion_r5006527064
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221191320.MMc1yYh9x2rj7q_n-5oCNeXGnIflPGP61lGc_6iWQZ4@z>

> diff --git a/pkgs/by-name/wa/wayscriber/package.nix b/pkgs/by-name/wa/wayscriber/package.nix
> @@ -4,44 +4,96 @@
> [...]
> +
> +    install -Dm644 packaging/icons/wayscriber.svg \
> +      $out/share/icons/hicolor/scalable/apps/wayscriber.svg
> +    install -Dm644 packaging/icons/wayscriber-symbolic.svg \
> +      $out/share/icons/hicolor/symbolic/apps/wayscriber-symbolic.svg
> +
> +    install -Dm644 config.example.toml \
> +      $out/share/doc/wayscriber/config.example.toml

I don't think we need this, `$out` is not easy to discover and it is much easier to just read the docs
