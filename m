From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: fix hwloc NUMA cpu allocation capability
Date: Wed, 22 Aug 2018 21:06:46 +0000
Message-ID: <45459.c415180181@nixpkgs.nixlore.dev>
In-Reply-To: <45459@nixpkgs.nixlore.dev>
References: <45459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45459#issuecomment-415180181
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45459&attempt_id=ae52742b-c8fa-4218-996a-a16036897a33)

The following builds were skipped because they don't evaluate on aarch64-linux: openmpi

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
