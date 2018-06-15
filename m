From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elisa: 0.1 -> 0.1.80
Date: Fri, 15 Jun 2018 18:49:38 +0000
Message-ID: <42062.c397711115@nixpkgs.nixlore.dev>
In-Reply-To: <42062@nixpkgs.nixlore.dev>
References: <42062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42062#issuecomment-397711115
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42062&attempt_id=87ea0f3d-0052-456a-bc79-7cad4c41abae)

The following builds were skipped because they don't evaluate on x86_64-darwin: elisa

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
