From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.eom: 1.21.0 -> 1.21.2
Date: Fri, 24 Aug 2018 17:56:12 +0000
Message-ID: <45597.c415834930@nixpkgs.nixlore.dev>
In-Reply-To: <45597@nixpkgs.nixlore.dev>
References: <45597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45597#issuecomment-415834930
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45597&attempt_id=1ca3a982-f4e1-49db-aa0d-1032e22a6cca)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.eom

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
