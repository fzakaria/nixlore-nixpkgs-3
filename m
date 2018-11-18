From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buck: use upstream version convention
Date: Sun, 18 Nov 2018 09:14:16 +0000
Message-ID: <50566.c439678397@nixpkgs.nixlore.dev>
In-Reply-To: <50566@nixpkgs.nixlore.dev>
References: <50566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50566#issuecomment-439678397
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50566&attempt_id=0e3fb0d7-fe2c-4533-a9d0-089c1f3c2219)

The following builds were skipped because they don't evaluate on aarch64-linux: buck

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
