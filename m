From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgba: 0.6.1 -> 0.6.3
Date: Sat, 16 Jun 2018 13:40:34 +0000
Message-ID: <42090.c397812928@nixpkgs.nixlore.dev>
In-Reply-To: <42090@nixpkgs.nixlore.dev>
References: <42090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42090#issuecomment-397812928
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42090&attempt_id=535c897a-3117-4c0e-9661-1c19a3c620cd)

The following builds were skipped because they don't evaluate on x86_64-darwin: mgba

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
