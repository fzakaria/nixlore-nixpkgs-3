From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pokerth: 1.1.1 -> 1.1.2, refactor, Qt 5
Date: Sat, 20 Oct 2018 08:29:38 +0000
Message-ID: <46920.c431560679@nixpkgs.nixlore.dev>
In-Reply-To: <46920@nixpkgs.nixlore.dev>
References: <46920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46920#issuecomment-431560679
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46920&attempt_id=cce46246-7a03-4d74-b91b-f53c765066a6)

The following builds were skipped because they don't evaluate on x86_64-darwin: pokerth, pokerth-server

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
