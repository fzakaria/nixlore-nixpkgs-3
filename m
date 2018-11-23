From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus-table-chinese: init at 1.8.2
Date: Fri, 23 Nov 2018 11:45:26 +0000
Message-ID: <50475.c441220925@nixpkgs.nixlore.dev>
In-Reply-To: <50475@nixpkgs.nixlore.dev>
References: <50475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50475#issuecomment-441220925
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50475&attempt_id=046c163c-33db-4e8e-b637-6c0ada6b8ee7)

The following builds were skipped because they don't evaluate on x86_64-darwin: ibus-engines.table-chinese

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
