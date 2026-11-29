From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] bun: build from source
Date: Sun, 29 Nov 2026 06:53:29 +0000
Message-ID: <555390.rc4730391973@nixpkgs.nixlore.dev>
In-Reply-To: <555390.rc4729437854@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev> <555390.rc4729437854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390#discussion_r4730391973
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129065329._Z7ZjRxuzN9dc9x0X2OMXYoprQoqm57SiLBZOPqeWos@z>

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

Whoops. You are completely right. Thank you for correcting my misunderstanding!
