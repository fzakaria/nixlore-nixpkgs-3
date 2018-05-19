From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.dpdk: 17.05.1 -> 17.11.2
Date: Sat, 19 May 2018 15:11:40 +0000
Message-ID: <40774.c390411413@nixpkgs.nixlore.dev>
In-Reply-To: <40774@nixpkgs.nixlore.dev>
References: <40774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40774#issuecomment-390411413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40774&attempt_id=7c4c75a4-9faa-42a7-8578-3bcceaaad3c2)

The following builds were skipped because they don't evaluate on aarch64-linux: linuxPackages.dpdk, linuxPackages.odp-dpdk, linuxPackages.pktgen

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
