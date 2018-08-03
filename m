From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] almonds: use python3
Date: Fri, 03 Aug 2018 16:22:35 +0000
Message-ID: <44411.c410304926@nixpkgs.nixlore.dev>
In-Reply-To: <44411@nixpkgs.nixlore.dev>
References: <44411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44411#issuecomment-410304926
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44411&attempt_id=aaa67a7d-1eb0-4eaf-892c-b55a8426f4f0)

The following builds were skipped because they don't evaluate on aarch64-linux: almonds

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
