From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust2: fix build with llvm 5.0.2 [18.03]
Date: Thu, 17 May 2018 14:16:23 +0000
Message-ID: <40672.c389882108@nixpkgs.nixlore.dev>
In-Reply-To: <40672@nixpkgs.nixlore.dev>
References: <40672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40672#issuecomment-389882108
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40672&attempt_id=190c1c23-e25f-4dc8-98ec-9e7373548f8c)

The following builds were skipped because they don't evaluate on aarch64-linux: faust2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
