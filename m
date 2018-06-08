From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.89.4 -> 2.107.3
Date: Fri, 08 Jun 2018 23:11:22 +0000
Message-ID: <41618.c395916413@nixpkgs.nixlore.dev>
In-Reply-To: <41618@nixpkgs.nixlore.dev>
References: <41618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41618#issuecomment-395916413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41618&attempt_id=ed89de73-b312-412b-8767-c1d90f6042b1)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.jenkins

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
