From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renpy: 6.99.14.3 -> 7.0.0
Date: Wed, 06 Jun 2018 00:36:30 +0000
Message-ID: <41515.c394903308@nixpkgs.nixlore.dev>
In-Reply-To: <41515@nixpkgs.nixlore.dev>
References: <41515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41515#issuecomment-394903308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41515&attempt_id=aa2d51bb-f8b6-40cf-9445-6787721a492c)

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
