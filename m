From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lightdm: 1.26.0 -> 1.28.0
Date: Thu, 30 Aug 2018 22:36:15 +0000
Message-ID: <45823.c417489526@nixpkgs.nixlore.dev>
In-Reply-To: <45823@nixpkgs.nixlore.dev>
References: <45823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45823#issuecomment-417489526
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45823&attempt_id=66c022f2-abfc-4918-ac48-416c1f9c28d5)

The following builds were skipped because they don't evaluate on x86_64-darwin: lightdm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
