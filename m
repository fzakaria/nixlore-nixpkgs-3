From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libircclient: 1.9 -> 1.10
Date: Sun, 02 Sep 2018 00:30:22 +0000
Message-ID: <45821.c417896543@nixpkgs.nixlore.dev>
In-Reply-To: <45821@nixpkgs.nixlore.dev>
References: <45821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45821#issuecomment-417896543
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45821&attempt_id=9ef836ef-141a-4f26-ad39-0c234e2f2e2b)

The following builds were skipped because they don't evaluate on x86_64-darwin: libircclient

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
