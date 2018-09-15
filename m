From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fuse: 0.2.1 -> 0.3.1 | refactor | python3 support
Date: Sat, 15 Sep 2018 10:53:10 +0000
Message-ID: <46665.c421552115@nixpkgs.nixlore.dev>
In-Reply-To: <46665@nixpkgs.nixlore.dev>
References: <46665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46665#issuecomment-421552115
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46665&attempt_id=c9aa8643-3fd5-4cf1-8255-b61268690e87)

The following builds were skipped because they don't evaluate on x86_64-darwin: python2.pkgs.fuse, python3.pkgs.fuse

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
