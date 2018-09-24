From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carp: init at unstable-2018-09-15
Date: Mon, 24 Sep 2018 13:07:32 +0000
Message-ID: <46770.c423968132@nixpkgs.nixlore.dev>
In-Reply-To: <46770@nixpkgs.nixlore.dev>
References: <46770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46770#issuecomment-423968132
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46770&attempt_id=8263f00a-0886-4e77-8152-c8489fb5f0bc)

The following builds were skipped because they don't evaluate on aarch64-linux: carp

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
