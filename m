From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.mutter: fix crash on startup with nvidia drivers
Date: Sun, 04 Nov 2018 12:20:22 +0000
Message-ID: <48047.c435664953@nixpkgs.nixlore.dev>
In-Reply-To: <48047@nixpkgs.nixlore.dev>
References: <48047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48047#issuecomment-435664953
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48047&attempt_id=8e7637e0-f1a4-49e4-bb10-671c058bb61a)

The following builds were skipped because they don't evaluate on x86_64-darwin: gnome3.mutter

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
