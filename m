From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbc: 1.3 -> 1.4
Date: Sun, 14 Oct 2018 01:59:03 +0000
Message-ID: <48361.c429589873@nixpkgs.nixlore.dev>
In-Reply-To: <48361@nixpkgs.nixlore.dev>
References: <48361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48361#issuecomment-429589873
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48361&attempt_id=acdcf05a-b925-4958-a2f0-9e4b6028fdec)

The following builds were skipped because they don't evaluate on x86_64-darwin: sbc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
