From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxterminal: 0.3.1 -> 0.3.2
Date: Wed, 03 Oct 2018 15:05:49 +0000
Message-ID: <47766.c426672059@nixpkgs.nixlore.dev>
In-Reply-To: <47766@nixpkgs.nixlore.dev>
References: <47766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47766#issuecomment-426672059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47766&attempt_id=aafe504b-b58b-4dcb-a617-08e11eaa3a75)

The following builds were skipped because they don't evaluate on x86_64-darwin: lxterminal

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
