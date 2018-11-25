From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deskew: init at 1.25
Date: Sun, 25 Nov 2018 04:40:08 +0000
Message-ID: <51011.c441414893@nixpkgs.nixlore.dev>
In-Reply-To: <51011@nixpkgs.nixlore.dev>
References: <51011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51011#issuecomment-441414893
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51011&attempt_id=5ba063e8-9768-4dc7-b8ab-1db2b418f0cc)

The following builds were skipped because they don't evaluate on x86_64-darwin: deskew

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
