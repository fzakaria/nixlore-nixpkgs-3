From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.termonad: Add dontCheck and remove from dont-distribute-packages.
Date: Sun, 02 Sep 2018 15:00:22 +0000
Message-ID: <45690.c417936796@nixpkgs.nixlore.dev>
In-Reply-To: <45690@nixpkgs.nixlore.dev>
References: <45690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45690#issuecomment-417936796
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45690&attempt_id=addaf070-a316-4e49-9fe7-ee9a48e271a7)

The following builds were skipped because they don't evaluate on aarch64-linux: haskellPackages.termonad

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
