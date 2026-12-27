From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: 2.39.6 -> 2.50.20
Date: Sun, 27 Dec 2026 13:05:06 +0000
Message-ID: <607452.rc5066409573@nixpkgs.nixlore.dev>
In-Reply-To: <607452.patch.0bba452ab986@nixpkgs.nixlore.dev>
References: <607452@nixpkgs.nixlore.dev> <607452.patch.0bba452ab986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607452#discussion_r5066409573
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227130506.PwG095-2lLNicq5Ki1IAnz03uk2DMr-2Yk41aXJBEOs@z>

> diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
> @@ -75,45 +71,54 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    jq -S . package.json > package.json.sorted
> +    mv package.json.sorted package.json
> +
> +    # deploy copies sqlite3 from the store, without the bindings built above
> +    pushd node_modules/.pnpm/sqlite3@*/node_modules/sqlite3
> +    npm_config_sqlite=${lib.getDev sqlite} node-gyp rebuild
> +    popd
> +    popd

We can reuse the built sqlite3 binding without rebuilding it:
```suggestion
    popd

    # deploy copies sqlite3 from the store, without the bindings built above
    mkdir -p $out/lib/n8n/node_modules/sqlite3/build/Release
    cp packages/cli/node_modules/sqlite3/build/Release/node_sqlite3.node \
      $out/lib/n8n/node_modules/sqlite3/build/Release/
```
