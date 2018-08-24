From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] singular: 4.1.1p2 -> 4.1.1p3
Date: Fri, 24 Aug 2018 10:27:45 +0000
Message-ID: <45439.c415719747@nixpkgs.nixlore.dev>
In-Reply-To: <45439@nixpkgs.nixlore.dev>
References: <45439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45439#issuecomment-415719747
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45439&attempt_id=1601a897-040d-431f-97f0-f5aa8b50e5b3)

The following builds were skipped because they don't evaluate on x86_64-darwin: singular

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
