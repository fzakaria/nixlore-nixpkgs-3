From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renpy: 7.0.0 -> 7.1.1
Date: Sun, 14 Oct 2018 01:45:53 +0000
Message-ID: <48358.c429589363@nixpkgs.nixlore.dev>
In-Reply-To: <48358@nixpkgs.nixlore.dev>
References: <48358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48358#issuecomment-429589363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48358&attempt_id=408d3baa-2d65-4816-bc51-85b831b898bf)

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
