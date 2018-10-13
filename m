From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: 1.0.2 -> 1.0.3
Date: Sat, 13 Oct 2018 23:27:55 +0000
Message-ID: <48342.c429583516@nixpkgs.nixlore.dev>
In-Reply-To: <48342@nixpkgs.nixlore.dev>
References: <48342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48342#issuecomment-429583516
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48342&attempt_id=cb09bc7c-de05-48e2-9328-8b2e24aa8517)

The following builds were skipped because they don't evaluate on x86_64-darwin: xdg-desktop-portal

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
