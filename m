From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osinfo-db: 20180531 -> 20180903
Date: Thu, 06 Sep 2018 22:23:20 +0000
Message-ID: <46218.c419260427@nixpkgs.nixlore.dev>
In-Reply-To: <46218@nixpkgs.nixlore.dev>
References: <46218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46218#issuecomment-419260427
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46218&attempt_id=b41eff1c-a65b-4c94-b529-66c1c77310f0)

The following builds were skipped because they don't evaluate on x86_64-darwin: osinfo-db

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
