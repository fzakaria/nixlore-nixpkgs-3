From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreoffice updates
Date: Sun, 18 Nov 2018 12:08:39 +0000
Message-ID: <50580.c439688046@nixpkgs.nixlore.dev>
In-Reply-To: <50580@nixpkgs.nixlore.dev>
References: <50580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50580#issuecomment-439688046
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50580&attempt_id=807a7f37-1d77-4716-8513-0af24c1afc29)

The following builds were skipped because they don't evaluate on aarch64-linux: libreoffice-fresh, libreoffice-still

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
