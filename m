From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.generic-lens: dontCheck
Date: Fri, 28 Sep 2018 08:48:52 +0000
Message-ID: <47424.c425367858@nixpkgs.nixlore.dev>
In-Reply-To: <47424@nixpkgs.nixlore.dev>
References: <47424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47424#issuecomment-425367858
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47424&attempt_id=4f888687-9c52-4060-92d8-da40acb6424f)

The following builds were skipped because they don't evaluate on aarch64-linux: haskellPackages.generic-lens

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
