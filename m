From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dde-session-ui: init at 4.5.1.10
Date: Sun, 21 Oct 2018 16:23:53 +0000
Message-ID: <48785.c431682532@nixpkgs.nixlore.dev>
In-Reply-To: <48785@nixpkgs.nixlore.dev>
References: <48785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48785#issuecomment-431682532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48785&attempt_id=12157da9-97ac-4143-97cf-67663ef5ecc1)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.dde-session-ui

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
