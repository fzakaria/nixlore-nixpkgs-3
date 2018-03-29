From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yakuake: 3.0.4 -> 3.0.5
Date: Thu, 29 Mar 2018 14:06:57 +0000
Message-ID: <38039.c377246478@nixpkgs.nixlore.dev>
In-Reply-To: <38039@nixpkgs.nixlore.dev>
References: <38039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38039#issuecomment-377246478
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38039&attempt_id=44dea002-03ca-4070-bfc1-e0e7a001214d)

The following builds were skipped because they don't evaluate on x86_64-darwin: yakuake

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
