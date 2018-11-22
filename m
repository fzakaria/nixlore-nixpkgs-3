From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: 0.23.1 -> 0.24.1
Date: Thu, 22 Nov 2018 22:40:56 +0000
Message-ID: <50929.c441129823@nixpkgs.nixlore.dev>
In-Reply-To: <50929@nixpkgs.nixlore.dev>
References: <50929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50929#issuecomment-441129823
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50929&attempt_id=462b2921-832b-4030-94f2-db1ffdaf2ea9)

The following builds were skipped because they don't evaluate on aarch64-linux: linuxPackages_4_14.sysdig

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
