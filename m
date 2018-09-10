From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacman: substitute paths in repo-add
Date: Mon, 10 Sep 2018 12:22:22 +0000
Message-ID: <46462.c419893524@nixpkgs.nixlore.dev>
In-Reply-To: <46462@nixpkgs.nixlore.dev>
References: <46462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46462#issuecomment-419893524
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46462&attempt_id=ef4926b0-d872-43d0-b7dd-56bf3e4e9112)

The following builds were skipped because they don't evaluate on x86_64-darwin: pacman

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
