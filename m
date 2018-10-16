From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-desktop-base: init at 2018.7.23
Date: Tue, 16 Oct 2018 11:16:31 +0000
Message-ID: <48552.c430198719@nixpkgs.nixlore.dev>
In-Reply-To: <48552@nixpkgs.nixlore.dev>
References: <48552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48552#issuecomment-430198719
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48552&attempt_id=04b1db77-ec03-490e-8473-65c65cdb4daf)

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
