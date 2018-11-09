From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irqbalance: 1.4.0 -> 1.5.0
Date: Fri, 09 Nov 2018 22:48:57 +0000
Message-ID: <50081.c437519618@nixpkgs.nixlore.dev>
In-Reply-To: <50081@nixpkgs.nixlore.dev>
References: <50081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50081#issuecomment-437519618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50081&attempt_id=9cff28dc-656d-4899-a4e8-7f20fe4456ba)

The following builds were skipped because they don't evaluate on x86_64-darwin: irqbalance

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
