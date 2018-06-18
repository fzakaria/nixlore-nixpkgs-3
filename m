From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nexus: allow overriding the package
Date: Mon, 18 Jun 2018 06:54:54 +0000
Message-ID: <41909.c397958631@nixpkgs.nixlore.dev>
In-Reply-To: <41909@nixpkgs.nixlore.dev>
References: <41909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41909#issuecomment-397958631
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41909&attempt_id=557abfa0-cd79-4adb-a743-df84fd2526b8)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.nexus

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
