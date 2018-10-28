From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] defaultCrateOverrides: add serde_derive
Date: Sun, 28 Oct 2018 21:58:28 +0000
Message-ID: <49373.c433745312@nixpkgs.nixlore.dev>
In-Reply-To: <49373@nixpkgs.nixlore.dev>
References: <49373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49373#issuecomment-433745312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49373&attempt_id=c85510b9-65f6-4619-b423-bb6239389c55)

The following builds were skipped because they don't evaluate on aarch64-linux: cargo-vendor

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
