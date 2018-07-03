From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] Attempt to fix ARG_MAX issue in Haskell
Date: Tue, 03 Jul 2018 18:32:15 +0000
Message-ID: <42928.c402252646@nixpkgs.nixlore.dev>
In-Reply-To: <42928@nixpkgs.nixlore.dev>
References: <42928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42928#issuecomment-402252646
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42928&attempt_id=0beab875-59ba-4163-be93-3019513a884b)

The following builds were skipped because they don't evaluate on aarch64-linux: haskellPackages.stack

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
