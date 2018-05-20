From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udiskie: 1.7.3 -> 1.7.4
Date: Sun, 20 May 2018 18:42:41 +0000
Message-ID: <40830.c390502327@nixpkgs.nixlore.dev>
In-Reply-To: <40830@nixpkgs.nixlore.dev>
References: <40830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40830#issuecomment-390502327
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40830&attempt_id=d7042c67-7489-4098-b635-1229b33becfc)

The following builds were skipped because they don't evaluate on aarch64-linux: python27Packages.udiskie

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
