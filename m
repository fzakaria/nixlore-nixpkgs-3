From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwts: 18.03.00 -> 18.05.00
Date: Wed, 06 Jun 2018 11:45:54 +0000
Message-ID: <41563.c395040295@nixpkgs.nixlore.dev>
In-Reply-To: <41563@nixpkgs.nixlore.dev>
References: <41563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41563#issuecomment-395040295
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41563&attempt_id=114e88f1-6c9e-4cde-8460-815c52bf378e)

The following builds were skipped because they don't evaluate on x86_64-darwin: fwts

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
