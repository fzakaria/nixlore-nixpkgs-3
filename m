From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] albert: 0.14.21 -> 0.14.22
Date: Wed, 31 Oct 2018 00:25:59 +0000
Message-ID: <49500.c434518495@nixpkgs.nixlore.dev>
In-Reply-To: <49500@nixpkgs.nixlore.dev>
References: <49500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49500#issuecomment-434518495
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49500&attempt_id=e595ee5d-bdb7-4b2b-a295-23e7055b5af7)

The following builds were skipped because they don't evaluate on x86_64-darwin: albert

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
