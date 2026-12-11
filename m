From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-surgeon: init at 0.1.17
Date: Fri, 11 Dec 2026 13:22:04 +0000
Message-ID: <528046.rc4888266384@nixpkgs.nixlore.dev>
In-Reply-To: <528046.patch.776b2ec5240e@nixpkgs.nixlore.dev>
References: <528046@nixpkgs.nixlore.dev> <528046.patch.776b2ec5240e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528046#discussion_r4888266384
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211132204.WDYTLlcoD02nG3x8FV_zrHuGkvmdRm5UO2lzZ83kZMU@z>

> diff --git a/pkgs/by-name/gi/git-surgeon/package.nix b/pkgs/by-name/gi/git-surgeon/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  postCheck = ''
> +    export GIT_CONFIG_GLOBAL=$(mktemp)
> +    git config --global init.defaultBranch main
> +    mkdir -p target/debug
> +    ln -s "$(pwd)/target/${stdenv.hostPlatform.rust.rustcTarget}/release/git-surgeon" target/debug/git-surgeon
> +    pytest tests/ -x
> +  '';
> +

Not blocking, but I think it's good practice to add `versionCheckHook` where possible.


```suggestion

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHok ];

```
