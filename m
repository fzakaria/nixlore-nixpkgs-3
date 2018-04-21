From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell Packages: Use correct version of indexed-list-literals for vector-sized-1.0.0.0
Date: Sat, 21 Apr 2018 06:13:56 +0000
Message-ID: <39265.c383271021@nixpkgs.nixlore.dev>
In-Reply-To: <39265@nixpkgs.nixlore.dev>
References: <39265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39265#issuecomment-383271021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39265&attempt_id=1bd3361b-c9bc-4d91-8abd-79f0b4ba33f0)

The following builds were skipped because they don't evaluate on aarch64-linux: haskellPackages.vector-sized_1_0_0_0

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
