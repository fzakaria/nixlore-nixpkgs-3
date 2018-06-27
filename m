From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.rpy2: fix python2 compatibility
Date: Wed, 27 Jun 2018 07:45:03 +0000
Message-ID: <42634.c400575452@nixpkgs.nixlore.dev>
In-Reply-To: <42634@nixpkgs.nixlore.dev>
References: <42634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42634#issuecomment-400575452
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42634&attempt_id=60e968a8-8e24-42f8-a6d2-4ef7aa302523)

The following builds were skipped because they don't evaluate on x86_64-darwin: python27Packages.rpy2, python36Packages.rpy2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
