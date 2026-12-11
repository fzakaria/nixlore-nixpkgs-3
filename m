From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-surgeon: init at 0.1.17
Date: Fri, 11 Dec 2026 13:08:27 +0000
Message-ID: <528046.rc4888120276@nixpkgs.nixlore.dev>
In-Reply-To: <528046.patch.776b2ec5240e@nixpkgs.nixlore.dev>
References: <528046@nixpkgs.nixlore.dev> <528046.patch.776b2ec5240e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528046#discussion_r4888120276
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211130827.CliKrO3nTJMVWOfFjEm2b-dIjZXzNDio9zj0_ipZYFk@z>

> diff --git a/pkgs/by-name/gi/git-surgeon/package.nix b/pkgs/by-name/gi/git-surgeon/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +      p.pytest-xdist
> +    ]))
> +    writableTmpDirAsHomeHook
> +  ];
> +
> +  postCheck = ''
> +    export GIT_CONFIG_GLOBAL=$(mktemp)
> +    git config --global init.defaultBranch main

I'd like a comment explaining why this is necessary.

```suggestion
    # Test suite assumes Git is configured with "main" as the default branch
    # name, and fails otherwise.
    export GIT_CONFIG_GLOBAL=$(mktemp)
    git config --global init.defaultBranch main
```
