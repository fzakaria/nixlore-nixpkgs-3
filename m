From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrazer: init at 2.3.1 (driver, daemon, lib and NixOS module)
Date: Fri, 21 Sep 2018 08:29:32 +0000
Message-ID: <47009.c423456508@nixpkgs.nixlore.dev>
In-Reply-To: <47009@nixpkgs.nixlore.dev>
References: <47009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47009#issuecomment-423456508
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47009&attempt_id=6024b01c-d36d-4ef0-9f8b-c0296e337e89)

The following builds were skipped because they don't evaluate on x86_64-darwin: linuxPackages.openrazer, python3Packages.openrazer, python3Packages.openrazer-daemon

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
