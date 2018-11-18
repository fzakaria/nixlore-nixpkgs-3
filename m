From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.uranium: 3.4.1 -> 3.5.1
Date: Sun, 18 Nov 2018 12:49:12 +0000
Message-ID: <50584.c439690419@nixpkgs.nixlore.dev>
In-Reply-To: <50584@nixpkgs.nixlore.dev>
References: <50584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50584#issuecomment-439690419
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50584&attempt_id=5644e6e3-3f18-4cf7-b562-b3ebe4d5c554)

The following builds were skipped because they don't evaluate on x86_64-darwin: python36Packages.uranium

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
