From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pqiv: 2.10.2 -> 2.10.3
Date: Tue, 17 Apr 2018 04:26:16 +0000
Message-ID: <39039.c381835442@nixpkgs.nixlore.dev>
In-Reply-To: <39039@nixpkgs.nixlore.dev>
References: <39039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39039#issuecomment-381835442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39039&attempt_id=53ff9cea-bfd7-4376-b3e5-372c07254e1d)

The following builds were skipped because they don't evaluate on x86_64-darwin: pqiv

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
