From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: remove unused LDFLAGS in generic-builder
Date: Thu, 19 Jul 2018 19:52:20 +0000
Message-ID: <43825.c406394148@nixpkgs.nixlore.dev>
In-Reply-To: <43825@nixpkgs.nixlore.dev>
References: <43825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43825#issuecomment-406394148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43825&attempt_id=d9048878-0bf4-4946-9308-40ef65bcf3d9)

The following builds were skipped because they don't evaluate on aarch64-linux: haskellPackages.aeson

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
