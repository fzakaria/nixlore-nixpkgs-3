From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia: 5.14.9 -> 5.15.0
Date: Sat, 07 Apr 2018 16:03:58 +0000
Message-ID: <38554.c379480064@nixpkgs.nixlore.dev>
In-Reply-To: <38554@nixpkgs.nixlore.dev>
References: <38554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38554#issuecomment-379480064
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38554&attempt_id=f73bb8cc-c555-4efd-b4b8-ed3c50cdd925)

The following builds were skipped because they don't evaluate on x86_64-darwin: insomnia

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
