From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.cx_oracle: fix dlopen, patchelf and fix library path for oracle-instantclient binaries
Date: Thu, 17 May 2018 17:34:18 +0000
Message-ID: <40688.c389947658@nixpkgs.nixlore.dev>
In-Reply-To: <40688@nixpkgs.nixlore.dev>
References: <40688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40688#issuecomment-389947658
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40688&attempt_id=84e3ce84-0ad9-4325-838a-29074f602f63)

The following builds were skipped because they don't evaluate on x86_64-linux: pythonPackages.cx_oracle

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
