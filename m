From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: fix test timeout and downgraded R tests
Date: Wed, 28 Nov 2018 22:10:22 +0000
Message-ID: <51191.c442624198@nixpkgs.nixlore.dev>
In-Reply-To: <51191@nixpkgs.nixlore.dev>
References: <51191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51191#issuecomment-442624198
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51191&attempt_id=1965f1ad-6db4-4e1f-91e1-f00178eaad58)

The following builds were skipped because they don't evaluate on x86_64-darwin: sage

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
