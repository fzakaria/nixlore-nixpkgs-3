From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rhine-music: init at 1.3.25
Date: Sat, 21 Nov 2026 11:28:32 +0000
Message-ID: <587941.rc4652237317@nixpkgs.nixlore.dev>
In-Reply-To: <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
References: <587941@nixpkgs.nixlore.dev> <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587941#discussion_r4652237317
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121112832.fb7b7fEVY00_8a0TbJwUlnzR2_zloSKfIcsWJM5Fc4E@z>

> diff --git a/pkgs/by-name/rh/rhine-music/package.nix b/pkgs/by-name/rh/rhine-music/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +  postInstall = ''
> +    # Vendored libraries are linked statically; their development files are not needed.
> +    rm -rf "$out/include" "$out/lib/cmake" "$out/lib/pkgconfig" "$out/share/utf8cpp"
> +    rm -f "$out/bin/taglib-config" "$out/lib/libtag.a"
> +    mkdir -p "$out/share/rhine-music-database" "$out/lib"
> +    cp -r ../output/native-resources/. "$out/share/rhine-music-database/"
> +    install -Dm644 ../LICENSE "$out/share/rhine-music-database/LICENSE"
> +    cp -r ../vendor/taglib ../vendor/utfcpp "$out/share/rhine-music-database/"

`vendor/taglib` and `vendor/utfcpp` include the vendored `.tar.gz` source archives, which shouldn't end up in `$out`. Following `scripts/build.cjs`, let's install only the license and `source.json` files (plus `qrcodegen` and `Qt-Licenses`) into `third-party/`.
