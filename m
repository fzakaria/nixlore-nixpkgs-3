From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] tdesktop: use wrapGAppsHook
Date: Mon, 02 Apr 2018 23:45:57 +0000
Message-ID: <38359.c378082935@nixpkgs.nixlore.dev>
In-Reply-To: <38359@nixpkgs.nixlore.dev>
References: <38359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38359#issuecomment-378082935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38359&attempt_id=2dbb260a-c83c-4c25-a12f-21d74acb947d)

The following builds were skipped because they don't evaluate on aarch64-linux: tdesktop

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
