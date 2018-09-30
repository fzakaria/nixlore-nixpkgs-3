From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dart: 1.24.3 -> 2.0.0
Date: Sun, 30 Sep 2018 20:48:58 +0000
Message-ID: <46533.c425750905@nixpkgs.nixlore.dev>
In-Reply-To: <46533@nixpkgs.nixlore.dev>
References: <46533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46533#issuecomment-425750905
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46533&attempt_id=dfa9830c-b008-45a6-93b2-9e4ef5d054d5)

The following builds were skipped because they don't evaluate on x86_64-darwin: dart_stable, dart_old

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
