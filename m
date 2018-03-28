From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] convmv: 2.04 -> 2.05
Date: Wed, 28 Mar 2018 15:17:40 +0000
Message-ID: <38005.c376924793@nixpkgs.nixlore.dev>
In-Reply-To: <38005@nixpkgs.nixlore.dev>
References: <38005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38005#issuecomment-376924793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38005&attempt_id=75ec79bf-1c5b-4ed1-b4f1-df6438bcf5b7)

The following builds were skipped because they don't evaluate on x86_64-darwin: convmv

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
