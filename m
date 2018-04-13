From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpy2: unbreak build
Date: Fri, 13 Apr 2018 12:48:34 +0000
Message-ID: <38814.c381124725@nixpkgs.nixlore.dev>
In-Reply-To: <38814@nixpkgs.nixlore.dev>
References: <38814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38814#issuecomment-381124725
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38814&attempt_id=e0c0a3a5-2447-4a4c-9528-c1f7f66e4617)

The following builds were skipped because they don't evaluate on aarch64-linux: python3Packages.rpy2, python2Packages.rpy2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
