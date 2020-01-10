From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix store imports from NixOS modules
Date: Fri, 10 Jan 2020 09:26:27 +0000
Message-ID: <77416.c572947459@nixpkgs.nixlore.dev>
In-Reply-To: <77416@nixpkgs.nixlore.dev>
References: <77416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77416#issuecomment-572947459
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test doesn't work on hydra https://hydra.nixos.org/build/110012375.

```
$ nix-instantiate -E 'import ./default.nix { modules = [ ./import-from-store.nix ];}' -A 'config.enable' --eval-only
building '/build/test-tmp/store/gi6gwzqhpfwz517wh9pgwkz9byhbazws-derivation.drv'...
sh: can't create /build/test-tmp/store/pnanwkr93hh14rlhjl6bf8j3igbqh6ji-derivation: nonexistent directory
builder for '/build/test-tmp/store/gi6gwzqhpfwz517wh9pgwkz9byhbazws-derivation.drv' failed with exit code 1
```
