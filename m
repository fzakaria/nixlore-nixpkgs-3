From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geant4: v10.0.2 -> v10.4.1, define datasets seperately, add dependencies for enableInventor
Date: Sat, 12 May 2018 20:14:19 +0000
Message-ID: <39514.c388580100@nixpkgs.nixlore.dev>
In-Reply-To: <39514@nixpkgs.nixlore.dev>
References: <39514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39514#issuecomment-388580100
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39514&attempt_id=5f73df9d-9380-4baf-abb2-31cf59a6548a)

The following builds were skipped because they don't evaluate on x86_64-darwin: geant4.v10_0_2, geant4.v10_4_1, soxt

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
