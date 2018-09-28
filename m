From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] google-chrome, treewide: fix patchelf usages to not crash constantly, patchelf as native
Date: Fri, 28 Sep 2018 17:29:32 +0000
Message-ID: <47444.c425509277@nixpkgs.nixlore.dev>
In-Reply-To: <47444@nixpkgs.nixlore.dev>
References: <47444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47444#issuecomment-425509277
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47444&attempt_id=27be503e-78ab-4f75-8e49-39d603230e2d)

The following builds were skipped because they don't evaluate on aarch64-linux: virtualbox

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
