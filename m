From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dtkcore: 2.0.9.4 -> 2.0.9.5
Date: Sat, 10 Nov 2018 07:56:03 +0000
Message-ID: <50141.c437566204@nixpkgs.nixlore.dev>
In-Reply-To: <50141@nixpkgs.nixlore.dev>
References: <50141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50141#issuecomment-437566204
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50141&attempt_id=d5ac533e-ee12-40b7-84dc-55881565fedb)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.dtkcore

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
