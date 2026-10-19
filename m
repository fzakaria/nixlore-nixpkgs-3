From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediawiki-mcp-server: init at 0.25.0
Date: Mon, 19 Oct 2026 20:48:54 +0000
Message-ID: <575651.rc4318712656@nixpkgs.nixlore.dev>
In-Reply-To: <575651.patch.b67a4ab00747@nixpkgs.nixlore.dev>
References: <575651@nixpkgs.nixlore.dev> <575651.patch.b67a4ab00747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575651#discussion_r4318712656
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261019204854.reD_PVJJcmmn6663WvWuxt0GCItq_Pu2u7O8ghtyiCU@z>

> diff --git a/pkgs/by-name/me/mediawiki-mcp-server/package.nix b/pkgs/by-name/me/mediawiki-mcp-server/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    hash = "sha256-TZ4SwtZ69Eg4tRpWjaeRx7bBFeO94SOYvWFGllVxxOE=";
> +  };
> +
> +  # Drop the `prepare` lifecycle script: npm runs it automatically after
> +  # `npm install` and it usually triggers a build/bundle step that
> +  # reaches for paths outside the Nix store.
> +  preBuild = ''
> +    ${jq}/bin/jq 'del(.scripts.prepare)' package.json > package.json.tmp

```suggestion
    jq 'del(.scripts.prepare)' package.json > package.json.tmp
```
add that to nativeBuildInputs instead
