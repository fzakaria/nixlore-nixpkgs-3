From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marp: 0.0.11 -> 0.0.12
Date: Thu, 12 Apr 2018 11:58:00 +0000
Message-ID: <38839.c380779950@nixpkgs.nixlore.dev>
In-Reply-To: <38839@nixpkgs.nixlore.dev>
References: <38839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38839#issuecomment-380779950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38839&attempt_id=c1c40e46-cc1a-4e93-929c-ce23b7852116)

The following builds were skipped because they don't evaluate on x86_64-darwin: marp

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
