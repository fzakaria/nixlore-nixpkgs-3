From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backport tor-browser-bundle-bin minor update
Date: Sun, 07 Oct 2018 18:03:45 +0000
Message-ID: <48014.c427673584@nixpkgs.nixlore.dev>
In-Reply-To: <48014@nixpkgs.nixlore.dev>
References: <48014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48014#issuecomment-427673584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48014&attempt_id=d6855860-0aaa-4b85-9756-fbc3a11fd7da)

The following builds were skipped because they don't evaluate on aarch64-linux: torbrowser

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
