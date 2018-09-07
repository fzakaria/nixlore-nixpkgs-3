From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deepin-mutter: init at 3.20.34
Date: Fri, 07 Sep 2018 15:27:49 +0000
Message-ID: <46315.c419475949@nixpkgs.nixlore.dev>
In-Reply-To: <46315@nixpkgs.nixlore.dev>
References: <46315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46315#issuecomment-419475949
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46315&attempt_id=fba7e188-46f9-4831-8b77-1c32ba9b33f2)

The following builds were skipped because they don't evaluate on x86_64-darwin: cogl, clutter, deepin.deepin-mutter

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
