From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkstyle: 8.12 -> 8.13
Date: Tue, 16 Oct 2018 06:35:50 +0000
Message-ID: <48524.c430118122@nixpkgs.nixlore.dev>
In-Reply-To: <48524@nixpkgs.nixlore.dev>
References: <48524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48524#issuecomment-430118122
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48524&attempt_id=e22dfb0d-3c45-41d1-94ab-1a8a7441e2f7)

The following builds were skipped because they don't evaluate on aarch64-linux: checkstyle

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
