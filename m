From: "gbr-ufs" <gbr-ufs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] any2nix-{api, website}: init
Date: Fri, 25 Dec 2026 20:44:38 +0000
Message-ID: <607358.rc5057055966@nixpkgs.nixlore.dev>
In-Reply-To: <607358.rc5057014204@nixpkgs.nixlore.dev>
References: <607358@nixpkgs.nixlore.dev> <607358.rc5057014204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607358#discussion_r5057055966
X-GitHub-Login: gbr-ufs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225204438.ztNwY7SJfPulGBr3lJ3GwQubJhG_9xxO0NDYQiKb9vo@z>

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

Thanks, I actually just learned about this from a different PR, but didn't apply here because I wanted quickly migrate this project to this account.
