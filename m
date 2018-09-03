From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Vapoursynth updates
Date: Mon, 03 Sep 2018 21:45:32 +0000
Message-ID: <45982.c418196738@nixpkgs.nixlore.dev>
In-Reply-To: <45982@nixpkgs.nixlore.dev>
References: <45982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45982#issuecomment-418196738
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45982&attempt_id=05255f37-a1f2-4d62-830e-3c549b69eee7)

The following builds were skipped because they don't evaluate on aarch64-linux: vapoursynth, vapoursynth-mvtools

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
