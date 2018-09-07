From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frostwire-bin: 6.7.1 -> 6.7.2
Date: Fri, 07 Sep 2018 05:46:28 +0000
Message-ID: <46283.c419329782@nixpkgs.nixlore.dev>
In-Reply-To: <46283@nixpkgs.nixlore.dev>
References: <46283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46283#issuecomment-419329782
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46283&attempt_id=6177e2fe-3236-4816-9d1a-8b06c92a7f68)

The following builds were skipped because they don't evaluate on aarch64-linux: frostwire-bin

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
