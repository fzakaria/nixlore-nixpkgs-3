From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confclerk: 0.6.1 -> 0.6.4
Date: Sun, 08 Apr 2018 01:29:25 +0000
Message-ID: <38584.c379511576@nixpkgs.nixlore.dev>
In-Reply-To: <38584@nixpkgs.nixlore.dev>
References: <38584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38584#issuecomment-379511576
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38584&attempt_id=d5c8fd17-9dfe-469e-9a05-55235ba3c29c)

The following builds were skipped because they don't evaluate on x86_64-darwin: confclerk

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
