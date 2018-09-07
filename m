From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drumgizmo: 0.9.15 -> 0.9.16
Date: Fri, 07 Sep 2018 11:23:41 +0000
Message-ID: <46296.c419410090@nixpkgs.nixlore.dev>
In-Reply-To: <46296@nixpkgs.nixlore.dev>
References: <46296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46296#issuecomment-419410090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46296&attempt_id=34cb7dad-e186-414e-ae3d-11e2e36c9485)

The following builds were skipped because they don't evaluate on x86_64-darwin: drumgizmo

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
