From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ahoviewer: 1.4.9 -> 1.5.0; add useUnrar option
Date: Sun, 25 Mar 2018 16:04:13 +0000
Message-ID: <37657.c375981526@nixpkgs.nixlore.dev>
In-Reply-To: <37657@nixpkgs.nixlore.dev>
References: <37657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37657#issuecomment-375981526
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37657&attempt_id=abc7d6bb-4abb-44fe-9fee-d985a5a0e00e)

The following builds were skipped because they don't evaluate on x86_64-darwin: ahoviewer

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
