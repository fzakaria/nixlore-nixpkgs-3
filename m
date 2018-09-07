From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avfs: 1.0.5 -> 1.0.6
Date: Fri, 07 Sep 2018 11:29:08 +0000
Message-ID: <46306.c419411255@nixpkgs.nixlore.dev>
In-Reply-To: <46306@nixpkgs.nixlore.dev>
References: <46306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46306#issuecomment-419411255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46306&attempt_id=2e2c6658-db63-45e4-81cc-bee820fed9c5)

The following builds were skipped because they don't evaluate on x86_64-darwin: avfs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
