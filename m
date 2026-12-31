From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electrum-ltc: switch to a maintained fork
Date: Thu, 31 Dec 2026 15:55:03 +0000
Message-ID: <592169.c8258816648@nixpkgs.nixlore.dev>
In-Reply-To: <592169@nixpkgs.nixlore.dev>
References: <592169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592169#issuecomment-8258816648
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force pushed with 4.9.0 update, and fixes like avoiding double-wrapping.

Currently blocked by #607741

For review, use:
```nix
nix build --impure --expr '
  (import ./. {
    overlays = [
      (_: prev: {
        python3Packages = prev.python3Packages.overrideScope (_: pprev: {
          construct-classes = pprev.construct-classes.overridePythonAttrs {
            pythonRelaxBuildSystem = [ "flit-core" ];
          };
        });
      })
    ];
  }).electrum-ltc
' -L
```
