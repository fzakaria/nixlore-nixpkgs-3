From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-control-center: 1.20.3 -> 1.21.0
Date: Wed, 18 Jul 2018 17:09:21 +0000
Message-ID: <43748.c406005783@nixpkgs.nixlore.dev>
In-Reply-To: <43748@nixpkgs.nixlore.dev>
References: <43748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43748#issuecomment-406005783
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43748&attempt_id=b6ef5d36-89a6-4bd1-b705-b729bd24659a)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-control-center

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
