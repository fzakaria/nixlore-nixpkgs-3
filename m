From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: make systemd create /run directory for us
Date: Fri, 03 Aug 2018 12:59:49 +0000
Message-ID: <44392.c410245889@nixpkgs.nixlore.dev>
In-Reply-To: <44392@nixpkgs.nixlore.dev>
References: <44392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44392#issuecomment-410245889
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44392&attempt_id=f5d2a284-2da3-45c7-a51b-438885eb4348)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.graphite

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
