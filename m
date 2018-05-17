From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust2: fix build with llvm 5.0.2 [18.03]
Date: Thu, 17 May 2018 14:16:12 +0000
Message-ID: <40672.c389882051@nixpkgs.nixlore.dev>
In-Reply-To: <40672@nixpkgs.nixlore.dev>
References: <40672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40672#issuecomment-389882051
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40672&attempt_id=310d0dd7-9b0a-4d0e-852f-4e4e0ac8a539)

The following builds were skipped because they don't evaluate on x86_64-darwin: faust2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
