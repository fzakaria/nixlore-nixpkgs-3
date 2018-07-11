From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.reprex: fix build
Date: Wed, 11 Jul 2018 14:26:51 +0000
Message-ID: <43360.c404189254@nixpkgs.nixlore.dev>
In-Reply-To: <43360@nixpkgs.nixlore.dev>
References: <43360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43360#issuecomment-404189254
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43360&attempt_id=82dab5a4-d71d-4f43-b3da-9f6c97659431)

The following builds were skipped because they don't evaluate on aarch64-linux: rPackages.reprex

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
