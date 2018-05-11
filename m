From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmrig: 2.6.1 -> 2.6.2
Date: Fri, 11 May 2018 01:04:01 +0000
Message-ID: <40309.c388229227@nixpkgs.nixlore.dev>
In-Reply-To: <40309@nixpkgs.nixlore.dev>
References: <40309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40309#issuecomment-388229227
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40309&attempt_id=3a32404f-4672-4e8a-b56e-ba81c5ad26f7)

The following builds were skipped because they don't evaluate on aarch64-linux: xmrig

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
