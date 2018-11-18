From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uclibc: 1.0.30 -> 1.0.31
Date: Sun, 18 Nov 2018 07:31:26 +0000
Message-ID: <50549.c439673532@nixpkgs.nixlore.dev>
In-Reply-To: <50549@nixpkgs.nixlore.dev>
References: <50549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50549#issuecomment-439673532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50549&attempt_id=353a50ed-83eb-47e4-98eb-9fd16002a8c0)

The following builds were skipped because they don't evaluate on x86_64-darwin: uclibc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
