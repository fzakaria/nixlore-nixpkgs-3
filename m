From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] idrisPackages: add quantities library
Date: Sun, 05 Aug 2018 21:02:21 +0000
Message-ID: <44483.c410547801@nixpkgs.nixlore.dev>
In-Reply-To: <44483@nixpkgs.nixlore.dev>
References: <44483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44483#issuecomment-410547801
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44483&attempt_id=fe1ec9c9-1aaa-49cf-8441-c893327d2c9a)

The following builds were skipped because they don't evaluate on aarch64-linux: idrisPackages.quantities

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
