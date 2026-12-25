From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] any2nix-{api, website}: init
Date: Fri, 25 Dec 2026 20:31:05 +0000
Message-ID: <607358.rc5057002490@nixpkgs.nixlore.dev>
In-Reply-To: <607358.patch.0c8b22b3f9c4@nixpkgs.nixlore.dev>
References: <607358@nixpkgs.nixlore.dev> <607358.patch.0c8b22b3f9c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607358#discussion_r5057002490
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225203105.fVNZ_Gq3-FpO3DFl8oTgb-PTQspeJ5LnodtjGxp8Gwk@z>

> diff --git a/pkgs/by-name/an/any2nix-cli/package.nix b/pkgs/by-name/an/any2nix-cli/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    $out/bin/any2nix --man > any2nix.1
> +    installManPage any2nix.1
> +    installShellCompletion --cmd any2nix \
> +      --bash <($out/bin/any2nix --completions bash) \
> +      --zsh <($out/bin/any2nix --completions zsh) \
> +      --fish <($out/bin/any2nix --completions fish)
> +  '';
> +  passthru.updateScript = nix-update-script { };

same for all of the `updateScript`s, I think they're going to end up picking the wrong crate's tags. You might have to do something like
```suggestion
  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version-regex=any2nix-cli-v(.*)" ];
  };
```
specifying the specific crate for each package
