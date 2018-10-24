From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: wrap with openmp in LD_LIBRARY_PATH
Date: Wed, 24 Oct 2018 20:44:36 +0000
Message-ID: <48926.c432821234@nixpkgs.nixlore.dev>
In-Reply-To: <48926@nixpkgs.nixlore.dev>
References: <48926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48926#issuecomment-432821234
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48926&attempt_id=8d4e99b0-3e1c-4eb0-b5c5-3bf003fa402e)

The following builds were skipped because they don't evaluate on aarch64-linux: mkl

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
