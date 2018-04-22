From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arb: 2.8.1 -> 2.13.0
Date: Sun, 22 Apr 2018 21:56:13 +0000
Message-ID: <39346.c383415462@nixpkgs.nixlore.dev>
In-Reply-To: <39346@nixpkgs.nixlore.dev>
References: <39346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39346#issuecomment-383415462
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39346&attempt_id=2813415e-61f8-4fa0-95ae-3022d4ecf88e)

The following builds were skipped because they don't evaluate on x86_64-darwin: arb

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
