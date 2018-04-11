From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeld: 1.8.0 -> 1.8.1
Date: Wed, 11 Apr 2018 18:34:03 +0000
Message-ID: <38772.c380552676@nixpkgs.nixlore.dev>
In-Reply-To: <38772@nixpkgs.nixlore.dev>
References: <38772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38772#issuecomment-380552676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38772&attempt_id=b47b1acc-baae-4fc1-995a-07a9fa64cbdb)

The following builds were skipped because they don't evaluate on x86_64-darwin: babeld

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
