From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "ghc, haskell infra: #40642 direct to master"
Date: Wed, 23 May 2018 07:38:43 +0000
Message-ID: <40973.c391250869@nixpkgs.nixlore.dev>
In-Reply-To: <40973@nixpkgs.nixlore.dev>
References: <40973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40973#issuecomment-391250869
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40973&attempt_id=10faa13c-1ded-483c-b0f5-39face7a2d2b)

The following builds were skipped because they don't evaluate on aarch64-linux: ghc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
