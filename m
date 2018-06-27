From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.rpy2: fix python2 compatibility
Date: Wed, 27 Jun 2018 07:45:21 +0000
Message-ID: <42634.c400575540@nixpkgs.nixlore.dev>
In-Reply-To: <42634@nixpkgs.nixlore.dev>
References: <42634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42634#issuecomment-400575540
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42634&attempt_id=5f7f8655-56c4-4f06-a5c7-c317043ccc62)

The following builds were skipped because they don't evaluate on aarch64-linux: python27Packages.rpy2, python36Packages.rpy2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
