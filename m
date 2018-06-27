From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Upstream PLIST handling
Date: Wed, 27 Jun 2018 19:39:55 +0000
Message-ID: <42669.c400804662@nixpkgs.nixlore.dev>
In-Reply-To: <42669@nixpkgs.nixlore.dev>
References: <42669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42669#issuecomment-400804662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42669&attempt_id=f3aa71e7-31ee-4dd7-9b5f-69abf4e47851)

The following builds were skipped because they don't evaluate on x86_64-linux: darwin.adv_cmds

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
