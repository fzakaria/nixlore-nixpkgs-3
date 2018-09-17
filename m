From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice-fresh: 6.1.0.3 -> 6.1.1.2
Date: Mon, 17 Sep 2018 23:37:05 +0000
Message-ID: <46811.c422205441@nixpkgs.nixlore.dev>
In-Reply-To: <46811@nixpkgs.nixlore.dev>
References: <46811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46811#issuecomment-422205441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46811&attempt_id=91e049e0-543f-4466-9cb3-f207abad3db0)

The following builds were skipped because they don't evaluate on aarch64-linux: libreoffice-fresh

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
