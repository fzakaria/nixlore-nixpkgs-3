From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csa: init at 0.5.100810
Date: Sat, 29 Sep 2018 07:45:33 +0000
Message-ID: <47506.c425624752@nixpkgs.nixlore.dev>
In-Reply-To: <47506@nixpkgs.nixlore.dev>
References: <47506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47506#issuecomment-425624752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47506&attempt_id=bad8c4e6-be4e-4e85-9824-41f02ca80d00)

The following builds were skipped because they don't evaluate on x86_64-darwin: csa

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
