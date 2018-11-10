From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-desktop-base: 2018.7.23 -> 2018.10.29
Date: Sat, 10 Nov 2018 11:38:42 +0000
Message-ID: <50161.c437577864@nixpkgs.nixlore.dev>
In-Reply-To: <50161@nixpkgs.nixlore.dev>
References: <50161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50161#issuecomment-437577864
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50161&attempt_id=e816e023-b324-4447-9c21-300d99829357)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.deepin-desktop-base

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
