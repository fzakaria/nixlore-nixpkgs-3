From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scantailor-advanced: 1.0.14 -> 1.0.15
Date: Sun, 08 Jul 2018 00:47:54 +0000
Message-ID: <43162.c403252954@nixpkgs.nixlore.dev>
In-Reply-To: <43162@nixpkgs.nixlore.dev>
References: <43162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43162#issuecomment-403252954
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43162&attempt_id=a6e1a662-482c-4c8d-bca4-14cb4d8125ca)

The following builds were skipped because they don't evaluate on x86_64-darwin: scantailor-advanced

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
