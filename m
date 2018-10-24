From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.rpy2: 2.9.3 -> 2.9.4
Date: Wed, 24 Oct 2018 07:13:47 +0000
Message-ID: <48963.c432540243@nixpkgs.nixlore.dev>
In-Reply-To: <48963@nixpkgs.nixlore.dev>
References: <48963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48963#issuecomment-432540243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48963&attempt_id=8e8f2630-83e7-40f4-8a97-4fbd45cacc2a)

The following builds were skipped because they don't evaluate on x86_64-darwin: python36Packages.rpy2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
