From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renpy: 6.99.14.2 -> 6.99.14.3
Date: Fri, 20 Apr 2018 06:32:09 +0000
Message-ID: <39191.c382993980@nixpkgs.nixlore.dev>
In-Reply-To: <39191@nixpkgs.nixlore.dev>
References: <39191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39191#issuecomment-382993980
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39191&attempt_id=13b8cacf-a28f-45f5-92b7-7811c2c74c8b)

The following builds were skipped because they don't evaluate on x86_64-darwin: renpy

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
