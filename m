From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Qt Creator to version 4.6.2
Date: Sun, 15 Jul 2018 21:54:22 +0000
Message-ID: <43537.c405121292@nixpkgs.nixlore.dev>
In-Reply-To: <43537@nixpkgs.nixlore.dev>
References: <43537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43537#issuecomment-405121292
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43537&attempt_id=17c252f9-847e-43ab-92c9-6ab3d230352a)

The following builds were skipped because they don't evaluate on aarch64-linux: qtcreator

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
