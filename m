From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediawiki-mcp-server: init at 0.25.0
Date: Mon, 14 Dec 2026 14:26:16 +0000
Message-ID: <575651.rc4914505730@nixpkgs.nixlore.dev>
In-Reply-To: <575651.rc4914382813@nixpkgs.nixlore.dev>
References: <575651@nixpkgs.nixlore.dev> <575651.rc4914382813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575651#discussion_r4914505730
X-GitHub-Login: malikwirin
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

ok, how should I have been able to know that `fetchFromGithub` generates a set with `rev` if it does not stand here(https://noogle.dev/f/pkgs/fetchFromGitHub/)?
