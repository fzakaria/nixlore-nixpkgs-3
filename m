From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspell-hs: fix build
Date: Sun, 26 Aug 2018 19:05:43 +0000
Message-ID: <45633.c416061151@nixpkgs.nixlore.dev>
In-Reply-To: <45633@nixpkgs.nixlore.dev>
References: <45633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45633#issuecomment-416061151
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45633&attempt_id=9fc392d9-3109-41c1-b0b6-5ff71293a98c)

The following builds were skipped because they don't evaluate on aarch64-linux: haskellPackages.hunspell-hs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
