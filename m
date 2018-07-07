From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zookeeper: server fixes
Date: Sat, 07 Jul 2018 09:52:44 +0000
Message-ID: <43136.c403203888@nixpkgs.nixlore.dev>
In-Reply-To: <43136@nixpkgs.nixlore.dev>
References: <43136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43136#issuecomment-403203888
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43136&attempt_id=05fafd75-d2ad-4498-9df7-4b5f77d7ac2d)

The following builds were skipped because they don't evaluate on aarch64-linux: zookeeper

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
