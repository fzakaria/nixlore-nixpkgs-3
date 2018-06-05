From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opendune: init at 0.9
Date: Tue, 05 Jun 2018 22:23:00 +0000
Message-ID: <41415.c394879560@nixpkgs.nixlore.dev>
In-Reply-To: <41415@nixpkgs.nixlore.dev>
References: <41415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41415#issuecomment-394879560
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41415&attempt_id=dba67ef3-3b1c-48c3-b9ca-f5cf37e68e3e)

The following builds were skipped because they don't evaluate on x86_64-darwin: opendune

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
