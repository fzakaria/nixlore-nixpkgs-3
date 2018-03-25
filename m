From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] accounts-qt: 1.13 -> 1.15
Date: Sun, 25 Mar 2018 06:42:34 +0000
Message-ID: <37625.c375949254@nixpkgs.nixlore.dev>
In-Reply-To: <37625@nixpkgs.nixlore.dev>
References: <37625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37625#issuecomment-375949254
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37625&attempt_id=6123de68-d101-4755-a141-3ade3f90d6b4)

The following builds were skipped because they don't evaluate on x86_64-darwin: accounts-qt

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
