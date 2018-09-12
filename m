From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git2r: add SSH support
Date: Wed, 12 Sep 2018 08:07:12 +0000
Message-ID: <46547.c420553116@nixpkgs.nixlore.dev>
In-Reply-To: <46547@nixpkgs.nixlore.dev>
References: <46547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46547#issuecomment-420553116
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46547&attempt_id=65a51f56-1b28-4bce-beea-e9c7d856d191)

The following builds were skipped because they don't evaluate on aarch64-linux: rPackages.git2r

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
