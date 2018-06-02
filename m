From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.22.2 -> 0.22.3
Date: Sat, 02 Jun 2018 07:41:18 +0000
Message-ID: <41380.c394066913@nixpkgs.nixlore.dev>
In-Reply-To: <41380@nixpkgs.nixlore.dev>
References: <41380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41380#issuecomment-394066913
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41380&attempt_id=c0bd2209-61ac-4ff2-9b85-ea29eb133c5d)

The following builds were skipped because they don't evaluate on aarch64-linux: ponyc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
