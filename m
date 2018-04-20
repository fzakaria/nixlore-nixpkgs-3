From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.caja: 1.20.1 -> 1.21.0
Date: Fri, 20 Apr 2018 18:36:19 +0000
Message-ID: <39272.c383185253@nixpkgs.nixlore.dev>
In-Reply-To: <39272@nixpkgs.nixlore.dev>
References: <39272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39272#issuecomment-383185253
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39272&attempt_id=107452f5-4a45-4f2a-be2d-6c6ade6f460e)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.caja

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
