From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nilfs-utils: apply upstream patches to fix w/musl
Date: Mon, 26 Mar 2018 19:08:50 +0000
Message-ID: <37884.c376278002@nixpkgs.nixlore.dev>
In-Reply-To: <37884@nixpkgs.nixlore.dev>
References: <37884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37884#issuecomment-376278002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37884&attempt_id=e075ebff-c437-43c8-81b2-dfc68b4ba50d)

The following builds were skipped because they don't evaluate on x86_64-darwin: nilfs-utils

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
