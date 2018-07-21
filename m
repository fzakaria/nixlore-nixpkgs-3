From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libguestfs: 1.38.2 -> 1.38.3
Date: Sat, 21 Jul 2018 09:02:20 +0000
Message-ID: <43752.c406782315@nixpkgs.nixlore.dev>
In-Reply-To: <43752@nixpkgs.nixlore.dev>
References: <43752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43752#issuecomment-406782315
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43752&attempt_id=0f2fdfa7-712f-43d6-a8c1-64393d2ba9c4)

The following builds were skipped because they don't evaluate on x86_64-darwin: libguestfs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
