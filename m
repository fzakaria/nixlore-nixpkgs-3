From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbake: 2.6.2 -> 2.6.3
Date: Sat, 27 Oct 2018 18:55:30 +0000
Message-ID: <49302.c433646199@nixpkgs.nixlore.dev>
In-Reply-To: <49302@nixpkgs.nixlore.dev>
References: <49302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49302#issuecomment-433646199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49302&attempt_id=8d9dbedb-0a03-40c3-9fe4-21b1ec26a637)

The following builds were skipped because they don't evaluate on aarch64-linux: jbake

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
