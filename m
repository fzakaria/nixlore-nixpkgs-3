From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.haven: fix installation
Date: Thu, 12 Jul 2018 09:37:09 +0000
Message-ID: <43408.c404452874@nixpkgs.nixlore.dev>
In-Reply-To: <43408@nixpkgs.nixlore.dev>
References: <43408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43408#issuecomment-404452874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43408&attempt_id=8f32f4d4-1e5d-4ec3-ab32-ea0f610125f3)

The following builds were skipped because they don't evaluate on aarch64-linux: rPackages.haven

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
