From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: 2018.05.28.00 -> 2018.06.11.00
Date: Thu, 14 Jun 2018 14:43:23 +0000
Message-ID: <42014.c397321023@nixpkgs.nixlore.dev>
In-Reply-To: <42014@nixpkgs.nixlore.dev>
References: <42014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42014#issuecomment-397321023
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42014&attempt_id=bbcf7955-f20a-4511-ad27-0e74f6afcc88)

The following builds were skipped because they don't evaluate on aarch64-linux: folly

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
