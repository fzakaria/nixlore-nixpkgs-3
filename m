From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semodule-utils: init at 2.7
Date: Fri, 07 Sep 2018 15:27:22 +0000
Message-ID: <46028.c419475790@nixpkgs.nixlore.dev>
In-Reply-To: <46028@nixpkgs.nixlore.dev>
References: <46028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46028#issuecomment-419475790
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46028&attempt_id=f758511d-37aa-4cd1-941b-3b6ee26c2187)

The following builds were skipped because they don't evaluate on x86_64-darwin: semodule-utils

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
