From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lirc: add support for Python bindings
Date: Wed, 17 Oct 2018 05:49:03 +0000
Message-ID: <48603.c430497935@nixpkgs.nixlore.dev>
In-Reply-To: <48603@nixpkgs.nixlore.dev>
References: <48603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48603#issuecomment-430497935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48603&attempt_id=93bc7bce-187f-449f-926b-71af0cd68e65)

The following builds were skipped because they don't evaluate on x86_64-darwin: python3.pkgs.lirc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
