From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-terminal: 1.20.1 -> 1.21.0
Date: Sun, 08 Jul 2018 05:37:56 +0000
Message-ID: <43180.c403263990@nixpkgs.nixlore.dev>
In-Reply-To: <43180@nixpkgs.nixlore.dev>
References: <43180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43180#issuecomment-403263990
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43180&attempt_id=4c70e6a0-7c2d-4cf4-906d-e196d2971c76)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-terminal

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
