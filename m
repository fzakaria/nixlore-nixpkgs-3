From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 11.4.3 -> 11.4.4
Date: Sat, 03 Nov 2018 01:19:34 +0000
Message-ID: <49663.c435549831@nixpkgs.nixlore.dev>
In-Reply-To: <49663@nixpkgs.nixlore.dev>
References: <49663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49663#issuecomment-435549831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49663&attempt_id=833dbc5c-5b4c-48ea-9fdc-9063c73e2f63)

The following builds were skipped because they don't evaluate on x86_64-darwin: gitlab

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
