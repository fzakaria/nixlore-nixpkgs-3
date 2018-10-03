From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brogue: 1.7.4 -> 1.7.5
Date: Wed, 03 Oct 2018 23:10:02 +0000
Message-ID: <47830.c426833193@nixpkgs.nixlore.dev>
In-Reply-To: <47830@nixpkgs.nixlore.dev>
References: <47830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47830#issuecomment-426833193
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47830&attempt_id=584bc3d2-841f-4b70-b624-1768962d1080)

The following builds were skipped because they don't evaluate on aarch64-linux: brogue

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
