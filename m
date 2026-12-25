From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] any2nix-{api, website}: init
Date: Fri, 25 Dec 2026 20:34:14 +0000
Message-ID: <607358.rc5057014204@nixpkgs.nixlore.dev>
In-Reply-To: <607358.patch.0c8b22b3f9c4@nixpkgs.nixlore.dev>
References: <607358@nixpkgs.nixlore.dev> <607358.patch.0c8b22b3f9c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607358#discussion_r5057014204
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225203414.y9zimkDhCmXVN64vAYLSfUEOL9yY5agdrBbZiWODTxI@z>

> diff --git a/pkgs/by-name/an/any2nix-cli/package.nix b/pkgs/by-name/an/any2nix-cli/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  postInstall = ''
> +    $out/bin/any2nix --man > any2nix.1
> +    installManPage any2nix.1
> +    installShellCompletion --cmd any2nix \
> +      --bash <($out/bin/any2nix --completions bash) \
> +      --zsh <($out/bin/any2nix --completions zsh) \
> +      --fish <($out/bin/any2nix --completions fish)
> +  '';

might want to wrap in `lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)` so you don't break cross compilation
