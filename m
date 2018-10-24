From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.vcrpy: 1.13.0 -> 2.0.1
Date: Wed, 24 Oct 2018 06:33:41 +0000
Message-ID: <48958.c432530379@nixpkgs.nixlore.dev>
In-Reply-To: <48958@nixpkgs.nixlore.dev>
References: <48958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48958#issuecomment-432530379
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48958&attempt_id=2ca87d1a-5f8c-4932-9462-cf5734e3a9d4)

The following builds were skipped because they don't evaluate on x86_64-darwin: python36Packages.vcrpy

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
