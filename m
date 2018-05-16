From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-compass: init at 1.13.1
Date: Wed, 16 May 2018 19:38:18 +0000
Message-ID: <40199.c389640613@nixpkgs.nixlore.dev>
In-Reply-To: <40199@nixpkgs.nixlore.dev>
References: <40199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40199#issuecomment-389640613
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40199&attempt_id=2c146436-7715-44ac-96cb-53262e3b43b5)

The following builds were skipped because they don't evaluate on aarch64-linux: mongodb-compass

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
