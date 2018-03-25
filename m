From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpointerbarrier: 17.10 -> 17.11
Date: Sun, 25 Mar 2018 06:42:18 +0000
Message-ID: <37648.c375949228@nixpkgs.nixlore.dev>
In-Reply-To: <37648@nixpkgs.nixlore.dev>
References: <37648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37648#issuecomment-375949228
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37648&attempt_id=dbbe55da-7d7b-4d4f-a91d-57a1f439c241)

The following builds were skipped because they don't evaluate on x86_64-darwin: xpointerbarrier

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
