From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediawiki-mcp-server: init at 0.25.0
Date: Mon, 14 Dec 2026 14:23:45 +0000
Message-ID: <575651.rc4914466140@nixpkgs.nixlore.dev>
In-Reply-To: <575651.rc4914382813@nixpkgs.nixlore.dev>
References: <575651@nixpkgs.nixlore.dev> <575651.rc4914382813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575651#discussion_r4914466140
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mediawiki-mcp-server/package.nix b/pkgs/by-name/me/mediawiki-mcp-server/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  npmBuildScript = "build";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Model Context Protocol server for MediaWiki";
> +    homepage = "https://github.com/ProfessionalWiki/MediaWiki-MCP-Server";
> +    changelog = "https://github.com/ProfessionalWiki/MediaWiki-MCP-Server/blob/${finalAttrs.version}/CHANGELOG.md";

Yes!

Rev is better here because it always exists even when src fetched from specific commit.
Fwiw it's also recommended to use `src.tag` over `version`, here `rev` makes more sense though. :)
