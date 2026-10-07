From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcp-atlassian: init at 0.24.8
Date: Wed, 07 Oct 2026 16:52:40 +0000
Message-ID: <567590.rc4209621512@nixpkgs.nixlore.dev>
In-Reply-To: <567590.rc4202304397@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev> <567590.rc4202304397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590#discussion_r4209621512
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261007165240.22Df1TQQT0ttKTODkr62WOXgSEzIXUcy63rm9Pr96Qg@z>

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

Al 3 are outdated in nixpkgs. (As opposed to the `fakeredis` dependency in `mcp-atlassian`, which is _too new_ in nixpkgs). I'll bundle the updates into this PR, but `cattrs` might have to go in separately. If I keep it here, I'll have to re-target this PR to staging.
