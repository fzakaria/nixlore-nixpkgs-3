From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.fusepy: 2.0.4 -> 3.0.1
Date: Wed, 24 Oct 2018 14:24:27 +0000
Message-ID: <49016.c432679035@nixpkgs.nixlore.dev>
In-Reply-To: <49016@nixpkgs.nixlore.dev>
References: <49016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49016#issuecomment-432679035
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49016&attempt_id=58db96fa-56be-4c92-9799-fcca83e70f37)

The following builds were skipped because they don't evaluate on x86_64-darwin: python36Packages.fusepy

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
