From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-system-monitor: 1.20.0 -> 1.20.1
Date: Sun, 24 Jun 2018 05:00:16 +0000
Message-ID: <42490.c399729513@nixpkgs.nixlore.dev>
In-Reply-To: <42490@nixpkgs.nixlore.dev>
References: <42490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42490#issuecomment-399729513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42490&attempt_id=1574489a-80db-4c10-b97e-0bcff04e66fa)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-system-monitor

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
