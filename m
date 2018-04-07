From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getmail: 5.5 -> 5.6
Date: Sat, 07 Apr 2018 21:48:16 +0000
Message-ID: <38570.c379501596@nixpkgs.nixlore.dev>
In-Reply-To: <38570@nixpkgs.nixlore.dev>
References: <38570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38570#issuecomment-379501596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38570&attempt_id=20daff1b-59a6-4914-9347-4668174e11a1)

The following builds were skipped because they don't evaluate on x86_64-darwin: getmail

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
