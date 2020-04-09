From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just: 0.4.5 -> 0.5.10
Date: Thu, 09 Apr 2020 10:09:32 +0000
Message-ID: <84770.rc406099640@nixpkgs.nixlore.dev>
In-Reply-To: <84770.patch.39ac8da86745@nixpkgs.nixlore.dev>
References: <84770@nixpkgs.nixlore.dev> <84770.patch.39ac8da86745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84770#discussion_r406099640
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/just/default.nix b/pkgs/development/tools/just/default.nix
> @@ -20,22 +20,50 @@ rustPlatform.buildRustPackage rec {
> [...]
> +        --test invocation_directory \
> +        --test readme \
> +        --test search \
> +        --test shell \
> +        --test working_directory \
> +        -- ''${checkFlags} ''${checkFlagsArray+''${checkFlagsArray[@]}}
> +    runHook postCheck
> +  '';

Can we just skip the two failing cases, instead of enumerating all the working ones?

```suggestion
  checkPhase = ''
    runHook preCheck
    echo "Running cargo test --
        --skip edit
        --skip run_shebang
        ''${checkFlags} ''${checkFlagsArray+''${checkFlagsArray[@]}}"
    cargo test -- \
        --skip edit \
        --skip run_shebang \
        ''${checkFlags} ''${checkFlagsArray+"''${checkFlagsArray[@]}"}
    runHook postCheck
  '';
```
