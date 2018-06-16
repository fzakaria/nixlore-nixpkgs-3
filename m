From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snes9x-gtk: 1.54.1 -> 1.56.1
Date: Sat, 16 Jun 2018 01:24:09 +0000
Message-ID: <42085.c397776858@nixpkgs.nixlore.dev>
In-Reply-To: <42085@nixpkgs.nixlore.dev>
References: <42085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42085#issuecomment-397776858
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42085&attempt_id=6b924f58-9c39-4960-8cda-422d8fa405e5)

The following builds were skipped because they don't evaluate on x86_64-darwin: snes9x-gtk

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
