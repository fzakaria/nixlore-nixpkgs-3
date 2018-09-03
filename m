From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: Mark as broken on aarch64
Date: Mon, 03 Sep 2018 19:01:52 +0000
Message-ID: <46002.c418178148@nixpkgs.nixlore.dev>
In-Reply-To: <46002@nixpkgs.nixlore.dev>
References: <46002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46002#issuecomment-418178148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46002&attempt_id=11e7a577-fda2-4567-8e17-070133e764a6)

The following builds were skipped because they don't evaluate on aarch64-linux: gitea

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
