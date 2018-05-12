From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsmbios: re-enable python utilities
Date: Sat, 12 May 2018 22:53:43 +0000
Message-ID: <39022.c388588823@nixpkgs.nixlore.dev>
In-Reply-To: <39022@nixpkgs.nixlore.dev>
References: <39022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39022#issuecomment-388588823
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39022&attempt_id=43475d2b-d877-4f93-bcd2-4535a2af4935)

The following builds were skipped because they don't evaluate on aarch64-linux: fwupd, fwupdate

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
