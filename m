From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomecast: 1.4.0 -> 1.4.1
Date: Sat, 22 Sep 2018 21:32:43 +0000
Message-ID: <47191.c423774952@nixpkgs.nixlore.dev>
In-Reply-To: <47191@nixpkgs.nixlore.dev>
References: <47191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47191#issuecomment-423774952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47191&attempt_id=d6a402dc-58c7-4104-87a7-2aea61099757)

The following builds were skipped because they don't evaluate on x86_64-darwin: gnomecast

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
