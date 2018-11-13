From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: 0.2.1 -> 0.2.3
Date: Tue, 13 Nov 2018 21:08:10 +0000
Message-ID: <50326.c438436964@nixpkgs.nixlore.dev>
In-Reply-To: <50326@nixpkgs.nixlore.dev>
References: <50326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50326#issuecomment-438436964
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50326&attempt_id=7f76ee8e-3222-430f-a63f-ab4e8e6ba58a)

The following builds were skipped because they don't evaluate on aarch64-linux: alacritty

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
