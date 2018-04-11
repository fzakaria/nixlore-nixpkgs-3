From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efibootmgr: 15 -> 16
Date: Wed, 11 Apr 2018 08:21:15 +0000
Message-ID: <38737.c380369004@nixpkgs.nixlore.dev>
In-Reply-To: <38737@nixpkgs.nixlore.dev>
References: <38737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38737#issuecomment-380369004
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38737&attempt_id=f0e8ef07-1b50-4bf4-809c-5667943814bf)

The following builds were skipped because they don't evaluate on x86_64-darwin: efibootmgr

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
