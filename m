From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-workbench: 8.0.12 -> 8.0.13
Date: Sat, 27 Oct 2018 10:46:24 +0000
Message-ID: <49234.c433610136@nixpkgs.nixlore.dev>
In-Reply-To: <49234@nixpkgs.nixlore.dev>
References: <49234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49234#issuecomment-433610136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49234&attempt_id=587ff4f4-c1a4-4047-a517-eb866f3d8e79)

The following builds were skipped because they don't evaluate on aarch64-linux: mysql-workbench

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
