From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmrig: 2.6.3 -> 2.6.4
Date: Fri, 13 Jul 2018 00:57:39 +0000
Message-ID: <43446.c404694067@nixpkgs.nixlore.dev>
In-Reply-To: <43446@nixpkgs.nixlore.dev>
References: <43446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43446#issuecomment-404694067
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43446&attempt_id=ac3013f7-08b5-4782-bb9b-959e807d01d3)

The following builds were skipped because they don't evaluate on aarch64-linux: xmrig

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
