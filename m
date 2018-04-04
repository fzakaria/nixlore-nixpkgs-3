From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xbursttools: Fix build
Date: Wed, 04 Apr 2018 01:56:43 +0000
Message-ID: <38412.c378455185@nixpkgs.nixlore.dev>
In-Reply-To: <38412@nixpkgs.nixlore.dev>
References: <38412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38412#issuecomment-378455185
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38412&attempt_id=b81cf4d0-2dbe-4d05-b38b-778d9e53e2e9)

The following builds were skipped because they don't evaluate on aarch64-linux: xbursttools

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
