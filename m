From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.git-annex-adapter: fix build
Date: Wed, 15 Aug 2018 15:55:34 +0000
Message-ID: <45061.c413243269@nixpkgs.nixlore.dev>
In-Reply-To: <45061@nixpkgs.nixlore.dev>
References: <45061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45061#issuecomment-413243269
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45061&attempt_id=5d5f4b2e-86e2-4666-9d20-c520e386c5bf)

The following builds were skipped because they don't evaluate on aarch64-linux: python3Packages.git-annex-adapter

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
