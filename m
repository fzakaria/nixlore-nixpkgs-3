From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wt: 3.3.10 -> 3.3.11, 4.0.3 -> 4.0.4
Date: Wed, 22 Aug 2018 22:43:07 +0000
Message-ID: <45491.c415207224@nixpkgs.nixlore.dev>
In-Reply-To: <45491@nixpkgs.nixlore.dev>
References: <45491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45491#issuecomment-415207224
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45491&attempt_id=9ab6e6db-917d-4150-b863-6d602cd5dc85)

The following builds were skipped because they don't evaluate on x86_64-darwin: wt3

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
