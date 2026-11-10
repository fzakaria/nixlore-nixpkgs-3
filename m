From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencode-browse: init at 0.4.0
Date: Tue, 10 Nov 2026 18:38:37 +0000
Message-ID: <585097.rc4528975249@nixpkgs.nixlore.dev>
In-Reply-To: <585097.patch.082e84b632cc@nixpkgs.nixlore.dev>
References: <585097@nixpkgs.nixlore.dev> <585097.patch.082e84b632cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585097#discussion_r4528975249
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261110183837.GCDp_EfS0CWjjhS7-GDu3WEaWV5YXlwYXcJsJjbsGDc@z>

> diff --git a/pkgs/by-name/op/opencode-browse/package.nix b/pkgs/by-name/op/opencode-browse/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    tar xzf "$ws" -C "$out/lib/browse/node_modules/ws" --strip-components=1
> +    tar xzf "$acorn" -C "$out/lib/browse/node_modules/acorn" --strip-components=1
> +    tar xzf "$pixelmatch" -C "$out/lib/browse/node_modules/pixelmatch" --strip-components=1
> +    tar xzf "$pngjs" -C "$out/lib/browse/node_modules/pngjs" --strip-components=1 \
> +      --delay-directory-restore
> +    # pngjs's tarball stores directory entries without the execute bit,
> +    # which would break module resolution; normalize the extracted modes.
> +    chmod -R u+rwX,go+rX,go-w "$out/lib/browse"

buildNpmPackage and npm install or deploy or so should handle most of that
