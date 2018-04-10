From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dit: init at 0.4
Date: Tue, 10 Apr 2018 06:42:14 +0000
Message-ID: <38670.c379991353@nixpkgs.nixlore.dev>
In-Reply-To: <38670@nixpkgs.nixlore.dev>
References: <38670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38670#issuecomment-379991353
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38670&attempt_id=7687acd6-53a0-48e4-b4fb-a7cc6ac5bf31)

The following builds were skipped because they don't evaluate on x86_64-darwin: dit

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
