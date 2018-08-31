From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pbrt: 2017-01-12 -> 2018-08-15; cmake 3.12 compatibility
Date: Fri, 31 Aug 2018 14:09:09 +0000
Message-ID: <45863.c417675971@nixpkgs.nixlore.dev>
In-Reply-To: <45863@nixpkgs.nixlore.dev>
References: <45863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45863#issuecomment-417675971
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45863&attempt_id=5aa793fb-37e8-4d84-8907-bafa62b46a1d)

The following builds were skipped because they don't evaluate on x86_64-darwin: pbrt

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
