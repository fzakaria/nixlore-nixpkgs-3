From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alacritty: 2018-08-30 -> 0.2.0 (backport)
Date: Mon, 01 Oct 2018 11:09:54 +0000
Message-ID: <47592.c425870151@nixpkgs.nixlore.dev>
In-Reply-To: <47592@nixpkgs.nixlore.dev>
References: <47592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47592#issuecomment-425870151
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47592&attempt_id=f38bf58f-7e7b-491a-960b-1c752d47261e)

The following builds were skipped because they don't evaluate on aarch64-linux: alacritty

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
