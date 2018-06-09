From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssl-cert-check: init at 3.31
Date: Sat, 09 Jun 2018 01:03:41 +0000
Message-ID: <41734.c395928120@nixpkgs.nixlore.dev>
In-Reply-To: <41734@nixpkgs.nixlore.dev>
References: <41734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41734#issuecomment-395928120
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41734&attempt_id=dbfa3ff4-17c8-4a78-a1a6-42d39e799d4c)

The following builds were skipped because they don't evaluate on x86_64-darwin: ssl-cert-check

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
