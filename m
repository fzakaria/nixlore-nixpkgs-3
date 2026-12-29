From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] driftmusic: 1.7.0 -> 1.8.0
Date: Tue, 29 Dec 2026 20:29:28 +0000
Message-ID: <607686.rc5090786440@nixpkgs.nixlore.dev>
In-Reply-To: <607686.patch.affdb340485c@nixpkgs.nixlore.dev>
References: <607686@nixpkgs.nixlore.dev> <607686.patch.affdb340485c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607686#discussion_r5090786440
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229202928._TyNO_YCP2X4biRwurTpHdD5rFulQoO8uN2JeHIhY00@z>

> diff --git a/pkgs/by-name/dr/driftmusic/package.nix b/pkgs/by-name/dr/driftmusic/package.nix
> @@ -32,11 +41,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>        }
> +
> +    installShellCompletion --cmd drift \
> +      --bash <($out/bin/drift --completions bash) \
> +      --zsh <($out/bin/drift --completions zsh) \
> +      --fish <($out/bin/drift --completions fish) \
> +      --powershell <($out/bin/drift --completions powershell)
>    '';

```suggestion
  '';
  
  dontUseCargoParallelTests = true;
```

this made tests pass on my machine :3
