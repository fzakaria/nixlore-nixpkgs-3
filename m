From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-menu: 3.3.10 -> 3.4.0
Date: Fri, 21 Sep 2018 00:17:25 +0000
Message-ID: <47084.c423374692@nixpkgs.nixlore.dev>
In-Reply-To: <47084@nixpkgs.nixlore.dev>
References: <47084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47084#issuecomment-423374692
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47084&attempt_id=2a619751-f7bc-49e2-9d0e-32512571b597)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.deepin-menu

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
