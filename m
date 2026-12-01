From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediawiki-mcp-server: init at 0.22.0
Date: Tue, 01 Dec 2026 23:04:17 +0000
Message-ID: <575651.rc4762287513@nixpkgs.nixlore.dev>
In-Reply-To: <575651.patch.9c92ce5e8011@nixpkgs.nixlore.dev>
References: <575651@nixpkgs.nixlore.dev> <575651.patch.9c92ce5e8011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575651#discussion_r4762287513
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201230417.wM0Y7Nb6uiL70t8-sjWFXXaMe1y76u2cPXDlEoyznJY@z>

> diff --git a/pkgs/by-name/me/mediawiki-mcp-server/package.nix b/pkgs/by-name/me/mediawiki-mcp-server/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    jq # needed for preBuild
> +  ];
> +
> +  # Drop the `prepare` lifecycle script: npm runs it automatically after
> +  # `npm install` and it usually triggers a build/bundle step that
> +  # reaches for paths outside the Nix store.

```suggestion
  # Disable the prepare script that runs after `npm install`,
  # because it tries to access paths outside the sandbox and we do not need it
```
