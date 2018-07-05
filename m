From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.eom: 1.20.1 -> 1.21.0
Date: Thu, 05 Jul 2018 18:25:09 +0000
Message-ID: <43028.c402811773@nixpkgs.nixlore.dev>
In-Reply-To: <43028@nixpkgs.nixlore.dev>
References: <43028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43028#issuecomment-402811773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43028&attempt_id=a7de5202-4aaa-4cfe-afa6-8c620d963de6)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.eom

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
