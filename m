From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-mutter: 3.20.34 -> 3.20.35
Date: Sat, 10 Nov 2018 07:09:02 +0000
Message-ID: <50135.c437564052@nixpkgs.nixlore.dev>
In-Reply-To: <50135@nixpkgs.nixlore.dev>
References: <50135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50135#issuecomment-437564052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50135&attempt_id=91f6d6a8-c8b9-4e8b-9e04-aa6c831d37e5)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.deepin-mutter

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
