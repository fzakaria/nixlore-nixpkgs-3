From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] praat: 6.0.37 -> 6.0.38
Date: Mon, 02 Apr 2018 15:24:58 +0000
Message-ID: <38335.c377954742@nixpkgs.nixlore.dev>
In-Reply-To: <38335@nixpkgs.nixlore.dev>
References: <38335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38335#issuecomment-377954742
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38335&attempt_id=8c447cf5-ea85-4dc3-9948-74f18d51338c)

The following builds were skipped because they don't evaluate on x86_64-darwin: praat

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
