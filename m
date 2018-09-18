From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.JuicyPixels: re-enable Haddock
Date: Tue, 18 Sep 2018 14:40:07 +0000
Message-ID: <46837.c422420798@nixpkgs.nixlore.dev>
In-Reply-To: <46837@nixpkgs.nixlore.dev>
References: <46837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46837#issuecomment-422420798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46837&attempt_id=aed02524-ab62-4d8d-a934-8ddb7aed2ccc)

The following builds were skipped because they don't evaluate on aarch64-linux: haskellPackages.JuicyPixels

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
