From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Jetbrains IDEA: 2018.1.3 -> 2018.1.4
Date: Sun, 03 Jun 2018 17:09:51 +0000
Message-ID: <41410.c394176413@nixpkgs.nixlore.dev>
In-Reply-To: <41410@nixpkgs.nixlore.dev>
References: <41410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41410#issuecomment-394176413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41410&attempt_id=7e485e75-7e6f-47c5-a47b-e4fcb9f05f1d)

The following builds were skipped because they don't evaluate on x86_64-darwin: jetbrains.idea-community

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
