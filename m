From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb_lite: Fix
Date: Wed, 04 Apr 2018 15:29:32 +0000
Message-ID: <38415.c378642377@nixpkgs.nixlore.dev>
In-Reply-To: <38415@nixpkgs.nixlore.dev>
References: <38415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38415#issuecomment-378642377
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38415&attempt_id=a1ec1e0f-a753-471a-a487-31c5c4c1ced6)

The following builds were skipped because they don't evaluate on aarch64-linux: rocksdb, rocksdb_lite

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
