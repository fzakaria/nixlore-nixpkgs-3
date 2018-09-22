From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] U-Boot: Add Orange Pi Zero Plus2 (H5) build
Date: Sat, 22 Sep 2018 22:20:35 +0000
Message-ID: <47187.c423777465@nixpkgs.nixlore.dev>
In-Reply-To: <47187@nixpkgs.nixlore.dev>
References: <47187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47187#issuecomment-423777465
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47187&attempt_id=a61eaba3-e765-484c-98b2-7d99ea42eb52)

The following builds were skipped because they don't evaluate on x86_64-linux: ubootOrangePiZeroPlus2H5

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
