From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] memtest86plus: fix, switch to using coreboot's branch
Date: Sun, 22 Apr 2018 17:49:16 +0000
Message-ID: <39335.c383399386@nixpkgs.nixlore.dev>
In-Reply-To: <39335@nixpkgs.nixlore.dev>
References: <39335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39335#issuecomment-383399386
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39335&attempt_id=37b8f2a7-0c86-4c4b-acec-1af916d6adf5)

The following builds were skipped because they don't evaluate on aarch64-linux: memtest86plus

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
