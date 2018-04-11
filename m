From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaTools: 1.1.5 -> 1.1.6
Date: Wed, 11 Apr 2018 09:07:41 +0000
Message-ID: <38742.c380382315@nixpkgs.nixlore.dev>
In-Reply-To: <38742@nixpkgs.nixlore.dev>
References: <38742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38742#issuecomment-380382315
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38742&attempt_id=cc6a4628-fb75-4fff-b3b1-77769bc491f6)

The following builds were skipped because they don't evaluate on x86_64-darwin: alsaTools

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
