From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkwave: 3.3.87 -> 3.3.89
Date: Sat, 31 Mar 2018 14:44:00 +0000
Message-ID: <38227.c377697820@nixpkgs.nixlore.dev>
In-Reply-To: <38227@nixpkgs.nixlore.dev>
References: <38227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38227#issuecomment-377697820
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38227&attempt_id=fe125c59-7039-4fb9-b090-c233cbfe73f3)

The following builds were skipped because they don't evaluate on x86_64-darwin: gtkwave

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
