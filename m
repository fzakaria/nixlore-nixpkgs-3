From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PySolFC: 2.0 -> 2.6.4
Date: Sun, 19 Aug 2018 22:14:12 +0000
Message-ID: <45347.c414159721@nixpkgs.nixlore.dev>
In-Reply-To: <45347@nixpkgs.nixlore.dev>
References: <45347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45347#issuecomment-414159721
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45347&attempt_id=cc874ee7-5cbb-4123-9e62-40968c863314)

The following builds were skipped because they don't evaluate on x86_64-darwin: pysolfc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
