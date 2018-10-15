From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Backport 18.09: haskellPackages.cryptonite: fix for aarch64 and re-enable tests
Date: Mon, 15 Oct 2018 21:54:47 +0000
Message-ID: <48486.c430028121@nixpkgs.nixlore.dev>
In-Reply-To: <48486@nixpkgs.nixlore.dev>
References: <48486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48486#issuecomment-430028121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48486&attempt_id=e15f7894-3a69-4344-bd64-c323a436c1a4)

The following builds were skipped because they don't evaluate on aarch64-linux: haskellPackages.cryptonite

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
