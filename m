From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_beta: stable -> 415.13
Date: Sun, 11 Nov 2018 01:01:46 +0000
Message-ID: <49950.c437634630@nixpkgs.nixlore.dev>
In-Reply-To: <49950@nixpkgs.nixlore.dev>
References: <49950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49950#issuecomment-437634630
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49950&attempt_id=e08fcdac-97dc-44f7-9cff-c4cdea1bf91f)

The following builds were skipped because they don't evaluate on x86_64-linux: linuxPackages.nvidia_x11_beta

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
