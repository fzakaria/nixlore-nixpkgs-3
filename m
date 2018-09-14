From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbd: add which to buildInputs
Date: Fri, 14 Sep 2018 17:02:00 +0000
Message-ID: <46635.c421421974@nixpkgs.nixlore.dev>
In-Reply-To: <46635@nixpkgs.nixlore.dev>
References: <46635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46635#issuecomment-421421974
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46635&attempt_id=3c2f597e-4ecf-4271-a803-b5dc647dc2dd)

The following builds were skipped because they don't evaluate on x86_64-darwin: nbd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
