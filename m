From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.frontc: 3.4 -> 3.4.1
Date: Wed, 28 Nov 2018 07:54:51 +0000
Message-ID: <51167.c442352760@nixpkgs.nixlore.dev>
In-Reply-To: <51167@nixpkgs.nixlore.dev>
References: <51167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51167#issuecomment-442352760
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51167&attempt_id=7f69bd41-3b8e-49a4-bd91-f66596988391)

The following builds were skipped because they don't evaluate on aarch64-linux: libbap

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
