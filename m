From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-workbench: 8.0.12 -> 8.0.13
Date: Sat, 27 Oct 2018 10:46:25 +0000
Message-ID: <49234.c433610138@nixpkgs.nixlore.dev>
In-Reply-To: <49234@nixpkgs.nixlore.dev>
References: <49234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49234#issuecomment-433610138
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49234&attempt_id=419d16b5-51f4-4ce6-aa71-bdd61dbccc2d)

The following builds were skipped because they don't evaluate on x86_64-darwin: mysql-workbench

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
