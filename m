From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin-shortcut-viewer: init at 1.3.5
Date: Tue, 04 Sep 2018 12:14:08 +0000
Message-ID: <46037.c418344608@nixpkgs.nixlore.dev>
In-Reply-To: <46037@nixpkgs.nixlore.dev>
References: <46037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46037#issuecomment-418344608
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46037&attempt_id=502ea0e0-3794-45e0-ab3b-c0cbab267434)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.deepin-shortcut-viewer, deepin.deepin-terminal

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
