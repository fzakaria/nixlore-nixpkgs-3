From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update configuration-common.nix
Date: Wed, 27 Jun 2018 12:26:27 +0000
Message-ID: <42629.c400653496@nixpkgs.nixlore.dev>
In-Reply-To: <42629@nixpkgs.nixlore.dev>
References: <42629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42629#issuecomment-400653496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42629&attempt_id=f88fa40f-8130-442d-90a1-ccc7ad11f099)

The following builds were skipped because they don't evaluate on aarch64-linux: haskellPackages.filecache

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
