From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcp-atlassian: init at 0.24.8
Date: Wed, 07 Oct 2026 17:08:43 +0000
Message-ID: <567590.rc4209718235@nixpkgs.nixlore.dev>
In-Reply-To: <567590.rc4202304397@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev> <567590.rc4202304397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590#discussion_r4209718235
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261007170843.BJx7kIF0s-Tpvb9Ejg4M8WIDy6c-xwlgws0JaOeNIhs@z>

> diff --git a/pkgs/development/python-modules/markdown-to-confluence/default.nix b/pkgs/development/python-modules/markdown-to-confluence/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    requests
> +    truststore
> +  ];
> +
> +  pythonRelaxDeps = [
> +    "cattrs"
> +    "orjson"
> +    "pymdown-extensions"

- https://github.com/NixOS/nixpkgs/pull/568793 exists already
- https://github.com/NixOS/nixpkgs/pull/571450 created (needs pygments update, quite a few rebuilds)
- https://github.com/NixOS/nixpkgs/pull/571488

All three of these cause heavy rebuilds. I added a comment after each so that we can remove them once the PRs get merged, but I wouldn't want to block this PR on all three of those.

It could be that some Confluence pages get incorrectly quoted due to the outdated pygments dependency, but in practice it hardly seemed to be an issue. The MCP server is functional even with the relaxed dependencies.
