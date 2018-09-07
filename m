From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netsurf.buildsystem: 1.6 -> 1.7
Date: Fri, 07 Sep 2018 00:53:49 +0000
Message-ID: <46249.c419286532@nixpkgs.nixlore.dev>
In-Reply-To: <46249@nixpkgs.nixlore.dev>
References: <46249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46249#issuecomment-419286532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46249&attempt_id=cd3f52dc-d993-41fa-bb04-ed8d74cc8293)

The following builds were skipped because they don't evaluate on x86_64-darwin: netsurf.buildsystem

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
