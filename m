From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qmlbox2d and gcompris: do not fix Qt version to 5.9 [WIP]
Date: Thu, 03 May 2018 16:02:36 +0000
Message-ID: <39932.c386346929@nixpkgs.nixlore.dev>
In-Reply-To: <39932@nixpkgs.nixlore.dev>
References: <39932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39932#issuecomment-386346929
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39932&attempt_id=08aeb66f-3818-4c4f-b212-8cd3b2ec5eb8)

The following builds were skipped because they don't evaluate on aarch64-linux: gcompris

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
