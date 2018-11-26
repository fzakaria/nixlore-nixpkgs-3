From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.rpy2: various fixes
Date: Mon, 26 Nov 2018 21:50:46 +0000
Message-ID: <51084.c441812367@nixpkgs.nixlore.dev>
In-Reply-To: <51084@nixpkgs.nixlore.dev>
References: <51084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51084#issuecomment-441812367
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51084&attempt_id=1272c62e-353a-4672-994c-a41daa053026)

The following builds were skipped because they don't evaluate on x86_64-darwin: python2.pkgs.rpy2, python3.pkgs.rpy2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
