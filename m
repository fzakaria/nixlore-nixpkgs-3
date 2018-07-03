From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multimc: create compatibility symlink to fix desktop icon (18.03)
Date: Tue, 03 Jul 2018 22:43:42 +0000
Message-ID: <42847.c402312764@nixpkgs.nixlore.dev>
In-Reply-To: <42847@nixpkgs.nixlore.dev>
References: <42847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42847#issuecomment-402312764
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42847&attempt_id=aefceb99-4bb7-4436-9e46-ca2b624320f1)

The following builds were skipped because they don't evaluate on aarch64-linux: multimc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
