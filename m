From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] servant-sphinx-documentation: fix sha256sum
Date: Mon, 13 Aug 2018 10:35:20 +0000
Message-ID: <44948.c412476567@nixpkgs.nixlore.dev>
In-Reply-To: <44948@nixpkgs.nixlore.dev>
References: <44948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44948#issuecomment-412476567
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44948&attempt_id=55104ac4-3a0e-4a7b-9b29-3715e3e2d806)

The following builds were skipped because they don't evaluate on aarch64-linux: haskellPackages.servant

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
