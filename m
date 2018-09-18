From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iasl: 20180313 -> 20180629
Date: Tue, 18 Sep 2018 16:21:52 +0000
Message-ID: <46272.c422458293@nixpkgs.nixlore.dev>
In-Reply-To: <46272@nixpkgs.nixlore.dev>
References: <46272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46272#issuecomment-422458293
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46272&attempt_id=2006f7e3-c79e-4366-a3e5-57fec414e8a0)

The following builds were skipped because they don't evaluate on aarch64-linux: xen-light

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
