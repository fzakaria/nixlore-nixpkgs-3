From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.base-compat-batteries: fix bad dependency
Date: Fri, 27 Apr 2018 10:36:49 +0000
Message-ID: <39456.c384933299@nixpkgs.nixlore.dev>
In-Reply-To: <39456@nixpkgs.nixlore.dev>
References: <39456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39456#issuecomment-384933299
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39456&attempt_id=195f595b-c3ce-4518-9361-f7fd1a09f15b)

The following builds were skipped because they don't evaluate on aarch64-linux: haskellPackages.base-compat-batteries

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
