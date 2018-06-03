From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Jetbrains IDEA: 2018.1.3 -> 2018.1.4
Date: Sun, 03 Jun 2018 17:12:31 +0000
Message-ID: <41410.c394176572@nixpkgs.nixlore.dev>
In-Reply-To: <41410@nixpkgs.nixlore.dev>
References: <41410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41410#issuecomment-394176572
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41410&attempt_id=2202a6ae-39dc-4270-b277-295619406310)

The following builds were skipped because they don't evaluate on aarch64-linux: jetbrains.idea-community

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
