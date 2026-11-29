From: "9bingyin" <9bingyin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] bun: build from source
Date: Sun, 29 Nov 2026 05:20:26 +0000
Message-ID: <555390.rc4730157616@nixpkgs.nixlore.dev>
In-Reply-To: <555390.rc4729437854@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev> <555390.rc4729437854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390#discussion_r4730157616
X-GitHub-Login: 9bingyin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129052026.XDVLcRytignYnKKXPqikuK7kanNb-LAHgiNkenJdmNo@z>

> diff --git a/pkgs/by-name/bu/bun-unwrapped/package.nix b/pkgs/by-name/bu/bun-unwrapped/package.nix
> @@ -0,0 +1,493 @@
> [...]
> +    runHook preInstall
> +
> +    install -Dm755 build/release/bun "$out/bin/bun"
> +    ln -s bun "$out/bin/bunx"
> +    installShellCompletion --cmd bun \
> +      --bash completions/bun.bash \
> +      --fish completions/bun.fish \
> +      --zsh completions/bun.zsh

`espflash` needs `canExecute` because it runs `$out/bin/espflash` to generate completions. In `bun-unwrapped`, the files under `completions/` are static files in the source tree. `installShellCompletion` copies them and does not run the built binary.
