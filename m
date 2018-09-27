From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] google-chrome, treewide: fix patchelf usages to not crash constantly, patchelf as native
Date: Thu, 27 Sep 2018 23:05:37 +0000
Message-ID: <47444.c425269739@nixpkgs.nixlore.dev>
In-Reply-To: <47444@nixpkgs.nixlore.dev>
References: <47444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47444#issuecomment-425269739
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47444&attempt_id=380e82d3-55a9-4f90-94a3-bf66d951610c)

The following builds were skipped because they don't evaluate on aarch64-linux: google-chrome, virtualbox

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
