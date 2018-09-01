From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cocoapods: 1.5.0 -> 1.5.3
Date: Sat, 01 Sep 2018 00:36:10 +0000
Message-ID: <45842.c417819980@nixpkgs.nixlore.dev>
In-Reply-To: <45842@nixpkgs.nixlore.dev>
References: <45842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45842#issuecomment-417819980
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45842&attempt_id=9b4e6dd7-11be-4f05-a56e-f15f77a4f214)

The following builds were skipped because they don't evaluate on aarch64-linux: cocoapods

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
