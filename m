From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansifilter: 2.10 -> 2.12
Date: Sat, 10 Nov 2018 17:39:39 +0000
Message-ID: <50198.c437601655@nixpkgs.nixlore.dev>
In-Reply-To: <50198@nixpkgs.nixlore.dev>
References: <50198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50198#issuecomment-437601655
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50198&attempt_id=0b250425-55c8-4495-ae8a-0d1a9747c369)

The following builds were skipped because they don't evaluate on x86_64-darwin: ansifilter

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
