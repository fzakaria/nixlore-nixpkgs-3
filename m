From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vampire: portability fixes
Date: Thu, 05 Jul 2018 15:31:15 +0000
Message-ID: <43071.c402762193@nixpkgs.nixlore.dev>
In-Reply-To: <43071@nixpkgs.nixlore.dev>
References: <43071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43071#issuecomment-402762193
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43071&attempt_id=6c65b158-3d0d-4f28-87f5-935d98228f73)

The following builds were skipped because they don't evaluate on aarch64-linux: vampire

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
