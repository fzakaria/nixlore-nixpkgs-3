From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: wrap with openmp in LD_LIBRARY_PATH
Date: Mon, 05 Nov 2018 04:30:42 +0000
Message-ID: <48926.c435752248@nixpkgs.nixlore.dev>
In-Reply-To: <48926@nixpkgs.nixlore.dev>
References: <48926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48926#issuecomment-435752248
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48926&attempt_id=b767b5d0-9f96-4f27-bcca-2760ae0bdc1e)

The following builds were skipped because they don't evaluate on x86_64-linux: mkl

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
