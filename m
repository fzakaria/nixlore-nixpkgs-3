From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-desktop: 1.20.3 -> 1.21.0
Date: Thu, 14 Jun 2018 10:41:01 +0000
Message-ID: <41991.c397251199@nixpkgs.nixlore.dev>
In-Reply-To: <41991@nixpkgs.nixlore.dev>
References: <41991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41991#issuecomment-397251199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41991&attempt_id=f75edde8-ee9f-4bde-bdd8-4998537c2987)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-desktop

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
