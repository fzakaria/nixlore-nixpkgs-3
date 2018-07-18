From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_volume=5Fkey:_0.3.10_=E2=86=92_0.3.11?=
Date: Wed, 18 Jul 2018 12:22:10 +0000
Message-ID: <43709.c405911918@nixpkgs.nixlore.dev>
In-Reply-To: <43709@nixpkgs.nixlore.dev>
References: <43709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43709#issuecomment-405911918
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43709&attempt_id=bed532b5-f1b8-4246-ae5f-57ad48a9e8f8)

The following builds were skipped because they don't evaluate on x86_64-darwin: volume_key

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
