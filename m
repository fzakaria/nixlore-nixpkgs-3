From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiled: 1.1.3 -> 1.1.4
Date: Fri, 30 Mar 2018 19:09:42 +0000
Message-ID: <38145.c377599267@nixpkgs.nixlore.dev>
In-Reply-To: <38145@nixpkgs.nixlore.dev>
References: <38145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38145#issuecomment-377599267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38145&attempt_id=53871554-d1a6-4955-9b89-bd05b3c432e5)

The following builds were skipped because they don't evaluate on x86_64-darwin: tiled

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
