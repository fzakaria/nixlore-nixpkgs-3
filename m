From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-surgeon: init at 0.1.17
Date: Fri, 11 Dec 2026 13:12:10 +0000
Message-ID: <528046.rc4888160010@nixpkgs.nixlore.dev>
In-Reply-To: <528046.patch.776b2ec5240e@nixpkgs.nixlore.dev>
References: <528046@nixpkgs.nixlore.dev> <528046.patch.776b2ec5240e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528046#discussion_r4888160010
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211131210.XDIvFYiU8ktYJRK_aV5dAnmLLfVGjrJDsE0ggb8nBOM@z>

> diff --git a/pkgs/by-name/gi/git-surgeon/package.nix b/pkgs/by-name/gi/git-surgeon/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    writableTmpDirAsHomeHook
> +  ];
> +
> +  postCheck = ''
> +    export GIT_CONFIG_GLOBAL=$(mktemp)
> +    git config --global init.defaultBranch main
> +    mkdir -p target/debug
> +    ln -s "$(pwd)/target/${stdenv.hostPlatform.rust.rustcTarget}/release/git-surgeon" target/debug/git-surgeon

Likewise, a comment explaining why this is necessary would be useful, since I don't think it's obvious.

```suggestion
    # Upstream's `just test` command runs the tests with a debug executable
    # that needs to be compiled separately.  The tests work fine with the
    # regular build, so use that rather than needing a separate throw-away
    # build.
    mkdir -p target/debug
    ln -s "$(pwd)/target/${stdenv.hostPlatform.rust.rustcTarget}/release/git-surgeon" target/debug/git-surgeon
```
