From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-jqr: fix build
Date: Sun, 19 Aug 2018 22:06:24 +0000
Message-ID: <45333.c414159332@nixpkgs.nixlore.dev>
In-Reply-To: <45333@nixpkgs.nixlore.dev>
References: <45333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45333#issuecomment-414159332
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45333&attempt_id=c0d1af6d-8a25-4d8f-8019-403460948bbd)

The following builds were skipped because they don't evaluate on aarch64-linux: rPackages.jqr

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
