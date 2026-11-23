From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediawiki-mcp-server: init at 0.25.0
Date: Mon, 23 Nov 2026 11:55:19 +0000
Message-ID: <575651.rc4665457781@nixpkgs.nixlore.dev>
In-Reply-To: <575651.rc4318712656@nixpkgs.nixlore.dev>
References: <575651@nixpkgs.nixlore.dev> <575651.rc4318712656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575651#discussion_r4665457781
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123115519.nMPh6yZRohkzwnXx9v9_GNHnD1q75DlLJfIT51eNkdg@z>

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

why is it preferable to work with `nativeBuildInputs` even though they can cause dead imports?
