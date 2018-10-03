From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.09] jackett: cherry-pick 0.10.250
Date: Wed, 03 Oct 2018 13:44:30 +0000
Message-ID: <47757.c426642690@nixpkgs.nixlore.dev>
In-Reply-To: <47757@nixpkgs.nixlore.dev>
References: <47757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47757#issuecomment-426642690
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47757&attempt_id=997bde8c-2750-4844-a25a-c2a89c9b0ada)

The following builds were skipped because they don't evaluate on aarch64-linux: jackett

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
