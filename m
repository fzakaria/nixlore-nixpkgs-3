From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvtop: init at 0.2.2
Date: Sun, 22 Jul 2018 23:16:42 +0000
Message-ID: <43909.c406904851@nixpkgs.nixlore.dev>
In-Reply-To: <43909@nixpkgs.nixlore.dev>
References: <43909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43909#issuecomment-406904851
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43909&attempt_id=3ceeafd1-e9ef-4880-8574-c6ee7142bd44)

The following builds were skipped because they don't evaluate on aarch64-linux: nvtop

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
