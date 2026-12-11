From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-surgeon: init at 0.1.17
Date: Fri, 11 Dec 2026 13:15:56 +0000
Message-ID: <528046.rc4888199813@nixpkgs.nixlore.dev>
In-Reply-To: <528046.patch.776b2ec5240e@nixpkgs.nixlore.dev>
References: <528046@nixpkgs.nixlore.dev> <528046.patch.776b2ec5240e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528046#discussion_r4888199813
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211131556.nX-lBkoQVXMhXhvmxZjTF6svP1cxgV8B_DRYPOTGNXU@z>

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

Nit: there's no need to execute `pwd` here, and running it this way means that if `pwd` fails, that error doesn't get noticed.  The overhead of executing `pwd` is trivial, and it's vanishingly unlikely that there'll be an error, but I think it's worth avoiding this pattern where possible, so it doesn't get copied in more problematic places.

```suggestion
    mkdir -p target/debug
    ln -s "$PWD/target/${stdenv.hostPlatform.rust.rustcTarget}/release/git-surgeon" target/debug/git-surgeon
```
