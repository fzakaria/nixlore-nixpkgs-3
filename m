From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: 3.3.4 -> 3.3.5
Date: Sun, 01 Apr 2018 01:14:52 +0000
Message-ID: <38274.c377735239@nixpkgs.nixlore.dev>
In-Reply-To: <38274@nixpkgs.nixlore.dev>
References: <38274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38274#issuecomment-377735239
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38274&attempt_id=ff3e08a4-8c05-4d85-bb9d-60bd0a6d8d8f)

The following builds were skipped because they don't evaluate on x86_64-darwin: arangodb

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
